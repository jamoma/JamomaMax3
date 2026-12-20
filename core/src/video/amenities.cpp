// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file amenities.cpp
 * @brief Implementation of the video controls of a model.
 */

#include "jamoma/video/amenities.hpp"

#include "jamoma/data.hpp"

#include <algorithm>
#include <map>
#include <mutex>
#include <string>

namespace jamoma::video {

namespace {

/** The controls, in the order of Levels. */
enum Control { Mute, Freeze, Bypass, Count };

/** Their names below `video/`. */
constexpr const char* kNames[Count] = {"mute", "freeze", "bypass"};

/** What each control does, as its description says it. */
constexpr const char* kDescriptions[Count] = {
    "When active, the model outputs a black frame",
    "When active, the model keeps outputting the frame it had",
    "When active, the model's input passes to its output unprocessed",
};

/** @param object What a port's node holds. @return True if it is a port tagged `video`. */
bool is_video(jamoma::Object* object)
{
    const auto* data = dynamic_cast<const Data*>(object);
    if (data == nullptr) {
        return false;
    }
    const auto tags = data->tags();
    return std::find(tags.begin(), tags.end(), "video") != tags.end();
}

} // namespace

/** The state: the ports and the parameters that exist. Main thread. */
struct VideoAmenities::Impl : std::enable_shared_from_this<VideoAmenities::Impl> {
    /** @param n The namespace. @param m The model. @param k The values to start with. */
    Impl(jamoma::Namespace& n, jamoma::Address m, const Levels& k) : ns(n), model(std::move(m)), kept(k) {}

    /** One control. */
    struct Parameter {
        std::unique_ptr<Data> data;     /**< The parameter, or null while the model has no use for it. */
        Subscription subscription;      /**< Its registration (released before the data goes). */
    };

    /** The ports of one kind, by address: whether each is tagged `video`. */
    using Ports = std::map<std::string, bool>;

    jamoma::Namespace& ns;                      /**< The namespace. */
    const jamoma::Address model;                /**< The model. */
    Levels kept;                                /**< Values waiting for their control. */
    std::array<Parameter, Count> parameters;    /**< The controls. */
    Ports inputs;                               /**< The model's `video/in.*`. */
    Ports outputs;                              /**< The model's `video/out.*`. */
    std::recursive_mutex mutex;                 /**< Guards the ports: they may register from another thread. */

    /** @param name `in` or `out`. @return The pattern of the model's ports of that kind. */
    jamoma::Address pattern(const char* name) const { return jamoma::Address::parse(model.str() + "/video/" + name + ".*"); }

    /** @param ports The ports. @return True if one of them is tagged `video`. */
    static bool any(const Ports& ports)
    {
        return std::any_of(ports.begin(), ports.end(), [](const auto& port) { return port.second; });
    }

    /** Makes the controls the ports call for and removes the others. */
    void update()
    {
        std::lock_guard<std::recursive_mutex> lock(mutex);
        const bool in = any(inputs);
        const bool out = any(outputs);
        const bool wanted[Count] = {in || out, in || out, in};
        for (int c = 0; c < Count; ++c) {
            if (wanted[c] && !parameters[c].data) {
                make(c);
            } else if (!wanted[c] && parameters[c].data) {
                remove(c);
            }
        }
    }

    /** Removes a control. @param c Which. */
    void remove(int c)
    {
        parameters[c].subscription = Subscription();
        parameters[c].data.reset();
    }

    /** Creates a control, off or with the value that was kept for it. @param c Which. */
    void make(int c)
    {
        Parameter& p = parameters[c];
        p.data = std::make_unique<Data>(Service::Parameter);
        p.data->set_type(DataType::Boolean);
        p.data->set_default({0});
        p.data->set_description(kDescriptions[c]);
        p.data->set_tags({"generic"});
        p.data->command({0});
        if (kept[c]) {
            p.data->command(*kept[c]);
            kept[c].reset();
        }
        p.subscription = ns.subscribe(model.append(jamoma::Address::parse(std::string("video/") + kNames[c])), *p.data);
    }

    std::shared_ptr<void> input_watch;    /**< Observes the inputs. */
    std::shared_ptr<void> output_watch;   /**< Observes the outputs. */
};

VideoAmenities::VideoAmenities(jamoma::Namespace& ns, const jamoma::Address& model, const Levels& kept)
    : impl_(std::make_shared<Impl>(ns, model, kept))
{
    std::weak_ptr<Impl> weak = impl_;
    const auto changed = [weak](Impl::Ports Impl::*which) {
        return [weak, which](const jamoma::Address& address, jamoma::Object* object, bool) {
            if (const auto self = weak.lock()) {
                {
                    std::lock_guard<std::recursive_mutex> lock(self->mutex);
                    if (object != nullptr) {
                        ((*self).*which)[address.str()] = is_video(object);
                    } else {
                        ((*self).*which).erase(address.str());
                    }
                }
                self->update();
            }
        };
    };
    impl_->input_watch = ns.observe(impl_->pattern("in"), changed(&Impl::inputs));
    impl_->output_watch = ns.observe(impl_->pattern("out"), changed(&Impl::outputs));
    {
        std::lock_guard<std::recursive_mutex> lock(impl_->mutex);
        for (const Node* node : ns.find(impl_->pattern("in"))) {
            impl_->inputs[node->address().str()] = is_video(node->object());
        }
        for (const Node* node : ns.find(impl_->pattern("out"))) {
            impl_->outputs[node->address().str()] = is_video(node->object());
        }
    }
    impl_->update();
}

VideoAmenities::~VideoAmenities()
{
    impl_->input_watch.reset();
    impl_->output_watch.reset();
    for (int c = 0; c < Count; ++c) {
        impl_->remove(c);
    }
}

VideoAmenities::Levels VideoAmenities::levels() const
{
    Levels out = impl_->kept;
    for (int c = 0; c < Count; ++c) {
        if (impl_->parameters[c].data) {
            out[c] = impl_->parameters[c].data->value();
        }
    }
    return out;
}

} // namespace jamoma::video
