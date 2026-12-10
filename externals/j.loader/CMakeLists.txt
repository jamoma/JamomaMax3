# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

jamoma_add_external(NAME j.loader SOURCES j.loader.cpp EXTENSION)

# A release build refuses to name a commit with uncommitted changes (or none).
option(JAMOMA_REQUIRE_CLEAN_COMMIT "Fail the build when the checkout has uncommitted changes (release builds)" OFF)

# The commit being built, for the message at start. A target of its own, run at every build: the commit changes without CMake being run again.
set(commit_header "${CMAKE_CURRENT_BINARY_DIR}/generated/jamoma_commit.hpp")
add_custom_target(jamoma_commit
    COMMAND ${CMAKE_COMMAND} "-DSOURCE_DIR=${CMAKE_SOURCE_DIR}" "-DOUTPUT=${commit_header}" "-DREQUIRE_CLEAN=${JAMOMA_REQUIRE_CLEAN_COMMIT}" -P "${CMAKE_SOURCE_DIR}/cmake/JamomaCommit.cmake"
    BYPRODUCTS "${commit_header}"
    COMMENT "Noting the commit being built"
    VERBATIM)
add_dependencies(j_loader jamoma_commit)
target_include_directories(j_loader PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/generated")
