// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file model_page.hpp
 * @brief The HTML page that documents a model as it is now: its parameters, messages and returns with their attributes.
 */

#pragma once

#include <string>
#include <string_view>

#include "jamoma/address.hpp"
#include "jamoma/export.hpp"
#include "jamoma/namespace.hpp"

namespace jamoma {

/**
 * @brief Writes the page of a model, as the old objects wrote `<class>.model.html`: one table for the parameters, one for the messages and one
 * for the returns, each in the order of priority and name, the generic ones after the model's own.
 * @param ns The namespace. @param model The address of the model. @param model_class The class of the model (without `.model`).
 * @param description What the page says about the model under its title (may be empty).
 * @return The page, a complete HTML document in UTF-8. Call on the main thread.
 */
JAMOMA_API std::string model_page_html(Namespace& ns, const Address& model, std::string_view model_class, std::string_view description);

} // namespace jamoma
