// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file cue_script_test.cpp
 * @brief Unit tests for cue scripts: the reader and the player (docs/inventory/cue_script.md).
 */

#include <catch2/catch_test_macros.hpp>

#include <functional>
#include <memory>
#include <string>
#include <vector>

#include "jamoma/cue_script.hpp"
#include "jamoma/data.hpp"
#include "jamoma/model.hpp"
#include "manual_clock.hpp"

using jamoma::Atom;
using jamoma::CueScript;
using jamoma::CueScriptPlayer;
using jamoma::ScriptStep;
using jamoma::Value;
using jamoma::read_cue_script;

namespace {

/** @param text The lines of one cue. @return The steps they give. */
std::vector<ScriptStep> steps_of(const std::string& text)
{
    const CueScript script = read_cue_script("CUE x\n" + text);
    REQUIRE(script.cues.size() == 1);
    return script.cues[0].steps;
}

/** The demo script of the old cue_script model, as it is. */
const char* const kDemo = R"DEMO(##############################
CUE initialisation # (fold)
##############################

    # Model input_help
    
    /input_help/source pink
    /input_help/audio/gain 0.                   # Midi units can be specified as floats in Jamoma
    /input_help/balance 0.
    
    # Model filter_help
    /filter_help/filtertype bandpass
    /filter_help/audio/gain 0.
    /filter_help/audio/mix 100.000
    /filter_help/audio/bypass 0
    /filter_help/audio/mute 0
    /filter_help/view/freeze 0
    /filter_help/frequency 400.0
    /filter_help/q 1.472
    /filter_help/filtergain -1.780
    
    # Model output_help
    /output_help/audio/active 0                 # Turn off the dsp
    /output_help/ch.1 1
    /output_help/ch.2 2
    /output_help/audio/gain -70.000
    /output_help/record/filetype aiff
    /output_help/record/samptype int24
    /output_help/saturation/depth 10.000
    /output_help/saturation/active 1
    /output_help/limiter/preamp 6.000
    /output_help/limiter/postamp 0.000
    /output_help/limiter/lookahead 64
    /output_help/limiter/release 300.000
    /output_help/limiter/threshold -6.000
    /output_help/limiter/mode exponential
    /output_help/limiter/active 1
    /output_help/view/freeze 0
    /output_help/record/active 0
    
# (end)



##############################
CUE audio_on # (fold)
##############################

    # Model output_help
    /output_help/audio/active 1                 # Turn on the DSP

    # Model input_help
    /input_help/audio/gain -6.000 ramp 2000     # Ramp to this new value over 2 seconds...
    
    # Model filter_help
    /filter_help/audio/gain 0.000 ramp 2000

# (end)    



##############################
CUE fade_in # (fold)
##############################

    # Model output_help
    /output_help/audio/gain -5.000 ramp 2000

# (end)



##############################
CUE sweep # (fold)
##############################

    # Model filter_help
    /filter_help/frequency 3000 ramp 3000
    
    WAIT 6000                                   # The wait directive pauses us for 6 seconds
    
    /filter_help/frequency 800 ramp 3000

# (end)



##############################
CUE dataspaceDemo	# (fold)
##############################

	# This makes gain changes audible on cheap laptop speakers
	/filter_help/frequency 4000 ramp 200

    # Set gain using linear unit
	/output_help/audio/gain 1. linear
	
	WAIT 2000
	
    # Set gain using the default unit (dB)
	/output_help/audio/gain -24
	
	WAIT 2000
	
    # Ramp to new value specified using the linear unit
	/output_help/audio/gain 0.5 linear ramp 2000
		
	WAIT 4000
	
	# Change the ramp function from the default linear function to a cosince function
	/output_help/audio/gain:/ramp/function easeInOutSine
	# Options for regular functions: cosine, exponential, linear, logarithm, lowpass, power, smoothPolynomial, tanh, 
	# Options for window functions: bartlett, blackman, blackmanHarris, expodec, gauss, hamming, hanning, kaiser, nuttall, rectangular, trapezoid, tukey, welch
		
	# Now ramp using linear unit
	/output_help/audio/gain 1.0 linear ramp 2000

# (end)



##############################
CUE fade_out	# (fold)
##############################

	# If you've been utilising the WAIT command, it is a good idea to make
	# sure that the next event sets all parameters to expected final state of
	# previous cue. This prevents errouneous state in the case that the next cue
	# is triggered before the previous one had finished executing.
    /filter_help/frequency 800 ramp 200

    # Model output_help
    /output_help/audio/gain -70.000 ramp 5000    
    
# (end)



##############################
CUE audio_off	# (fold)
##############################
    
    # Model input_help
    /input_help/audio/gain 0 ramp 100
    
    # Model output_help
    /filter_help/audio/gain 0 ramp 100

    # Turn off the dsp
    /output_help/audio/active 0

# (end))DEMO";

/** A player with a clock and a queue of put-off work that the test drives by hand, and a record of what happened. */
struct Rig {
    /** @param text The script. */
    explicit Rig(const std::string& text)
    {
        CueScriptPlayer::Host host;
        host.send = [this](const jamoma::Address& a, const Value& v) {
            sent.push_back(a.str() + (v.empty() ? std::string() : " " + jamoma::to_string(v)));
            if (on_send)
                on_send(a.str());
            return a.str().find("/none") == std::string::npos;
        };
        host.later = [this](std::function<void()> f) { queue.push_back(std::move(f)); };
        host.report = [this](const std::string& m) { reports.push_back(m); };
        host.started = [this](const std::string& n) { events.push_back("started " + n); };
        host.finished = [this](const std::string& n) { events.push_back("finished " + n); };
        player = std::make_unique<CueScriptPlayer>(clock, host);
        player->set_script(read_cue_script(text));
    }
    /** Runs the work that has been put off; what it puts off waits for the next call. */
    void drain()
    {
        auto now = std::move(queue);
        queue.clear();
        for (auto& f : now)
            f();
    }
    /** @return What was sent since the last call. */
    std::vector<std::string> take()
    {
        auto out = std::move(sent);
        sent.clear();
        return out;
    }
    ManualClock clock;                              /**< The clock of the player. */
    std::vector<std::function<void()>> queue;       /**< The put-off work. */
    std::vector<std::string> sent, reports, events; /**< Sends, reports, and cues started and finished. */
    std::function<void(const std::string&)> on_send; /**< Called with the address of each send. */
    std::unique_ptr<CueScriptPlayer> player;        /**< The player. */
};

/** A list of sends. */
using Sends = std::vector<std::string>;

} // namespace

TEST_CASE("cue script: a cue starts at CUE and takes the first word as its name")
{
    const CueScript s = read_cue_script("CUE sweep # (fold)\n /f/x 3000 ramp 3000\n WAIT 6000 # c\n# (end)\nCUE two words\n");
    REQUIRE(s.names() == std::vector<std::string>{"sweep", "two"});
    REQUIRE(s.problems.empty());
    const auto& steps = s.cues[0].steps;
    REQUIRE(steps.size() == 2);
    REQUIRE(steps[0].kind == ScriptStep::Kind::Send);
    REQUIRE(steps[0].line == 2);
    REQUIRE(steps[0].address.str() == "/f/x");
    REQUIRE(steps[0].value == Value{Atom(3000), Atom("ramp"), Atom(3000)});
    REQUIRE(steps[1].kind == ScriptStep::Kind::Wait);
    REQUIRE(steps[1].line == 3);
    REQUIRE(steps[1].wait_ms == 6000.0);
    REQUIRE(s.find("two") != nullptr);
    REQUIRE(s.find("three") == nullptr);
}

TEST_CASE("cue script: comments are cut anywhere but inside quotes")
{
    REQUIRE(steps_of("/a 1#x")[0].value == Value{Atom(1)});
    REQUIRE(steps_of("/a \"b # c\" # d")[0].value == Value{Atom("b # c")});
}

TEST_CASE("cue script: numbers keep their kind")
{
    const Value v = steps_of("/a 0. 1 -2.5 x \"3\"")[0].value;
    REQUIRE(v.size() == 5);
    REQUIRE(v[0].is_float());
    REQUIRE(v[1].is_int());
    REQUIRE(v[2].is_float());
    REQUIRE(v[3].is_symbol());
    REQUIRE(v[4].is_symbol());
    REQUIRE(v[4].as_symbol() == "3");
}

TEST_CASE("cue script: an address alone sends no value, and attribute addresses pass through")
{
    const auto steps = steps_of("/m/preset/clear\n/o/audio/gain:/ramp/function easeInOutSine");
    REQUIRE(steps.size() == 2);
    REQUIRE(steps[0].value.empty());
    REQUIRE(steps[1].address.attribute() == "ramp/function");
    REQUIRE(steps[1].value == Value{Atom("easeInOutSine")});
}

TEST_CASE("cue script: faulty lines are reported and skipped")
{
    const CueScript s = read_cue_script("/before 1\n"     // 1: ignored without a word
                                        "CUE\n"           // 2: no name
                                        "/lost 1\n"       // 3
                                        "CUE a\n"         // 4
                                        "/kept 1\n"       // 5
                                        "CUE a\n"         // 6: twice
                                        "/lost 2\n"       // 7
                                        "CUE b\n"         // 8
                                        "WAIT\n"          // 9
                                        "WAIT x\n"        // 10
                                        "WAIT -1\n"       // 11
                                        "wait 100\n"      // 12
                                        "hello 1\n"       // 13
                                        "\"/a\" 1\n");     // 14
    REQUIRE(s.names() == std::vector<std::string>{"a", "b"});
    REQUIRE(s.cues[0].steps.size() == 1);
    REQUIRE(s.cues[1].steps.empty());
    const std::vector<int> lines{2, 6, 9, 10, 11, 12, 13, 14};
    REQUIRE(s.problems.size() == lines.size());
    for (std::size_t i = 0; i < lines.size(); ++i)
        REQUIRE(s.problems[i].rfind("line " + std::to_string(lines[i]) + ": ", 0) == 0);
}

TEST_CASE("cue script: files from other systems are read")
{
    const CueScript s = read_cue_script("\xEF\xBB\xBF" "CUE forspill-\xC3\xA6\xC3\xB8\xC3\xA5\r\n\t/a\t1\r\nWAIT 10\r\n");
    REQUIRE(s.problems.empty());
    REQUIRE(s.names() == std::vector<std::string>{"forspill-\xC3\xA6\xC3\xB8\xC3\xA5"});
    REQUIRE(s.cues[0].steps.size() == 2);
    REQUIRE(s.cues[0].steps[0].value == Value{Atom(1)});
}

TEST_CASE("cue script: the old demo script is read")
{
    const CueScript s = read_cue_script(kDemo);
    REQUIRE(s.problems.empty());
    REQUIRE(s.names() == std::vector<std::string>{"initialisation", "audio_on", "fade_in", "sweep", "dataspaceDemo", "fade_out", "audio_off"});
    const auto& sweep = s.find("sweep")->steps;
    REQUIRE(sweep.size() == 3);
    REQUIRE(sweep[1].kind == ScriptStep::Kind::Wait);
    REQUIRE(sweep[1].wait_ms == 6000.0);
    REQUIRE(s.find("initialisation")->steps.size() > 20);
}

TEST_CASE("cue script player: lines go out up to a wait, after the current event")
{
    Rig r("CUE a\n/x 1\n/y 2\nWAIT 6000\n/z 3\n");
    REQUIRE(r.player->cue("a"));
    REQUIRE(r.player->running());
    REQUIRE(r.take().empty());
    r.drain();
    REQUIRE(r.take() == Sends{"/x 1", "/y 2"});
    REQUIRE(r.events == Sends{"started a"});
    r.clock.advance(5999);
    r.drain();
    REQUIRE(r.take().empty());
    r.clock.advance(1);
    REQUIRE(r.take().empty()); // the clock only puts the work off
    r.drain();
    REQUIRE(r.take() == Sends{"/z 3"});
    REQUIRE(r.events == Sends{"started a", "finished a"});
    REQUIRE_FALSE(r.player->running());
}

TEST_CASE("cue script player: a new cue ends the one that waits")
{
    Rig r("CUE a\n/a 1\nWAIT 100\n/a 2\nCUE b\n/b 1\n");
    r.player->cue("a");
    r.drain();
    r.clock.advance(100); // the rest of a is queued
    r.player->cue("b");
    r.drain();
    r.clock.advance(1000);
    r.drain();
    REQUIRE(r.take() == Sends{"/a 1", "/b 1"});
}

TEST_CASE("cue script player: a line that starts a cue ends its own")
{
    Rig r("CUE a\n/go 1\n/a 2\nCUE b\n/b 1\n");
    r.on_send = [&](const std::string& a) {
        if (a == "/go")
            r.player->cue("b");
    };
    r.player->cue("a");
    r.drain();
    REQUIRE(r.take() == Sends{"/go 1"});
    r.drain();
    REQUIRE(r.take() == Sends{"/b 1"});
}

TEST_CASE("cue script player: a cue that calls itself sends once each time round")
{
    Rig r("CUE a\n/again\n/never\n");
    r.on_send = [&](const std::string&) { r.player->cue("a"); };
    r.player->cue("a");
    for (int i = 0; i < 5; ++i) {
        r.drain();
        REQUIRE(r.take() == Sends{"/again"});
    }
}

TEST_CASE("cue script player: a line may read another script, stop the player or destroy it")
{
    for (int what = 0; what < 3; ++what) {
        Rig r("CUE a\n/x 1\n/y 2\nWAIT 10\n/z 3\n");
        r.on_send = [&, what](const std::string&) {
            if (what == 0)
                r.player->set_script(read_cue_script("CUE other\n"));
            else if (what == 1)
                r.player->stop();
            else
                r.player.reset();
        };
        r.player->cue("a");
        r.drain();
        r.clock.advance(100);
        r.drain();
        REQUIRE(r.take() == Sends{"/x 1"});
        REQUIRE(r.events == Sends{"started a"});
    }
}

TEST_CASE("cue script player: nothing put off runs after the player is gone")
{
    Rig r("CUE a\n/x 1\nWAIT 10\n/y 2\n");
    r.player->cue("a");
    r.player.reset();
    r.drain();
    REQUIRE(r.take().empty());
    Rig s("CUE a\n/x 1\nWAIT 10\n/y 2\n");
    s.player->cue("a");
    s.drain();
    s.clock.advance(10);
    s.player.reset();
    s.drain();
    REQUIRE(s.take() == Sends{"/x 1"});
}

TEST_CASE("cue script player: a new script ends the cue, an unknown name does not")
{
    Rig r("CUE a\n/x 1\nWAIT 10\n/y 2\n");
    r.player->cue("a");
    r.drain();
    REQUIRE_FALSE(r.player->cue("nothing"));
    REQUIRE(r.reports.size() == 1);
    r.clock.advance(10);
    r.drain();
    REQUIRE(r.take() == Sends{"/x 1", "/y 2"});
    r.player->cue("a");
    r.drain();
    r.player->set_script(read_cue_script("CUE a\n/new 1\n"));
    REQUIRE_FALSE(r.player->running());
    r.clock.advance(10);
    r.drain();
    REQUIRE(r.take() == Sends{"/x 1"});
    REQUIRE(r.player->script().names() == Sends{"a"});
}

TEST_CASE("cue script player: view freeze and highlight are skipped, what nothing answers is reported once a run")
{
    Rig r("CUE a\n/m/view/freeze 0\n/m/view/highlight green\n/none 1\n/none 2\nWAIT 1\n/none 3\n/other/none 4\n");
    for (int run = 1; run <= 2; ++run) {
        r.player->cue("a");
        r.drain();
        r.clock.advance(1);
        r.drain();
        REQUIRE(r.take() == Sends{"/none 1", "/none 2", "/none 3", "/other/none 4"});
        REQUIRE(r.reports.size() == static_cast<std::size_t>(2 * run));
    }
    REQUIRE(r.reports[0].find("line 4") != std::string::npos);
    REQUIRE(r.reports[0].find("/none") != std::string::npos);
}

namespace {

/** A parameter of a given type, registered and holding a value. */
struct Held {
    /** @param ns The namespace. @param address The address. @param type The type. @param value The value. @param service The service. */
    Held(jamoma::Namespace& ns, const std::string& address, jamoma::DataType type, const Value& value,
         jamoma::Service service = jamoma::Service::Parameter)
        : data(service), subscription(ns.subscribe(jamoma::Address::parse(address), data))
    {
        data.set_type(type);
        data.command(value);
    }
    jamoma::Data data;                  /**< The data object. */
    jamoma::Subscription subscription;  /**< Its registration. */
};

} // namespace

TEST_CASE("cue script: the present values of every model, models in order of priority")
{
    jamoma::Namespace ns;
    jamoma::Model b(ns, jamoma::Address::parse("/b"));
    jamoma::Model a(ns, jamoma::Address::parse("/a"));
    jamoma::Model sub(ns, jamoma::Address::parse("/a/sub"));
    b.set_priority(2);
    Held level(ns, "/a/level", jamoma::DataType::Integer, {Atom(3)});
    Held inner(ns, "/a/sub/x", jamoma::DataType::Integer, {Atom(4)});
    Held other(ns, "/b/y", jamoma::DataType::Integer, {Atom(5)});
    Held go(ns, "/b/go", jamoma::DataType::Integer, {Atom(1)}, jamoma::Service::Message);
    Held meter(ns, "/b/meter", jamoma::DataType::Integer, {Atom(1)}, jamoma::Service::Return);
    Held empty(ns, "/b/none", jamoma::DataType::None, {});
    REQUIRE(jamoma::write_models_state(ns) == "# Module b\n/b/y 5\n# Module a\n/a/level 3\n/a/sub/x 4\n");
}

TEST_CASE("cue script: present values read back as they were")
{
    jamoma::Namespace ns;
    jamoma::Model m(ns, jamoma::Address::parse("/m"));
    const Value words{Atom("two words"), Atom("a#b"), Atom("12"), Atom("say \"x\""), Atom(12.0), Atom(7)};
    Held p(ns, "/m/p", jamoma::DataType::Generic, words);
    const CueScript script = read_cue_script("CUE x\n" + jamoma::write_models_state(ns));
    REQUIRE(script.problems.empty());
    REQUIRE(script.cues.at(0).steps.size() == 1);
    REQUIRE(script.cues[0].steps[0].address.str() == "/m/p");
    REQUIRE(script.cues[0].steps[0].value == p.data.value());
    REQUIRE(script.cues[0].steps[0].value.size() == words.size());
}

TEST_CASE("cue script: the command of the external editor")
{
    using jamoma::EditorSystem;
    using jamoma::editor_command;
    const std::string file = "/tmp/my \"cues\".txt";
    REQUIRE(editor_command(EditorSystem::Mac, "", file) == Sends{"/usr/bin/open", "-a", "TextEdit", file});
    REQUIRE(editor_command(EditorSystem::Mac, "none", file) == Sends{"/usr/bin/open", "-a", "TextEdit", file}); // as the old patch
    REQUIRE(editor_command(EditorSystem::Windows, "none", file) == Sends{"notepad.exe", file});
    REQUIRE(editor_command(EditorSystem::Mac, "textedit", file) == Sends{"/usr/bin/open", "-a", "TextEdit", file});
    REQUIRE(editor_command(EditorSystem::Mac, "TextMate.app", file) == Sends{"/usr/bin/open", "-a", "TextMate.app", file});
    REQUIRE(editor_command(EditorSystem::Windows, "", file) == Sends{"notepad.exe", file});
    REQUIRE(editor_command(EditorSystem::Windows, "notepad", file) == Sends{"notepad.exe", file});
    REQUIRE(editor_command(EditorSystem::Windows, "C:/e.exe", file) == Sends{"C:/e.exe", file});
}

TEST_CASE("cue script: a cue named by a number is found however the number is written")
{
    const CueScript s = read_cue_script("CUE 01\n/a 1\nCUE 1.50\n/b 1\nCUE 3.0\nCUE x1\nCUE 1\n");
    REQUIRE(s.names() == std::vector<std::string>{"01", "1.50", "3.0", "x1"});
    REQUIRE(s.problems.size() == 1); // `1` is `01` again
    REQUIRE(s.find("1") == &s.cues[0]);   // a Max message `cue 01` arrives as the integer 1
    REQUIRE(s.find("1.5") == &s.cues[1]); // and `cue 1.50` as 1.5
    REQUIRE(s.find("3") == &s.cues[2]);
    REQUIRE(s.find("3.0") == &s.cues[2]);
    REQUIRE(s.find("x01") == nullptr);
    REQUIRE(s.find("2") == nullptr);
}

TEST_CASE("cue script: lines may end with a carriage return alone")
{
    const CueScript s = read_cue_script("CUE a\r/a/b 1\rWAIT 5\r\rCUE b\r/a/b 2\r");
    REQUIRE(s.problems.empty());
    REQUIRE(s.names() == std::vector<std::string>{"a", "b"});
    REQUIRE(s.cues[0].steps.size() == 2);
    REQUIRE(s.cues[1].steps.at(0).line == 6);
}
