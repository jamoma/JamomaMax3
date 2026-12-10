# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
#
# cmake -DSOURCE_DIR=<repository> -DOUTPUT=<header> [-DREQUIRE_CLEAN=ON] -P JamomaCommit.cmake
#
# Writes a header that defines JAMOMA_COMMIT: the short id of the commit being built, with "+" after it if a file that git follows
# differs from that commit, and empty where there is no git or no repository (a source archive). Run at every build, because the commit
# changes without CMake being run again; the header is left alone when it would not change, so that nothing is rebuilt for it.

set(commit "")
find_package(Git QUIET)
if(GIT_FOUND)
    execute_process(COMMAND "${GIT_EXECUTABLE}" rev-parse --short=11 HEAD
        WORKING_DIRECTORY "${SOURCE_DIR}" RESULT_VARIABLE failed OUTPUT_VARIABLE id OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)
    if(failed EQUAL 0)
        set(commit "${id}")
        execute_process(COMMAND "${GIT_EXECUTABLE}" status --porcelain --untracked-files=no
            WORKING_DIRECTORY "${SOURCE_DIR}" OUTPUT_VARIABLE changes ERROR_QUIET)
        if(NOT changes STREQUAL "")
            string(APPEND commit "+")
        endif()
    endif()
endif()

# A release build (REQUIRE_CLEAN, from the option JAMOMA_REQUIRE_CLEAN_COMMIT) must name one commit exactly.
if(REQUIRE_CLEAN)
    if(commit STREQUAL "")
        message(FATAL_ERROR "A release build needs a git checkout: the commit being built cannot be found.")
    elseif(commit MATCHES "[+]$")
        message(FATAL_ERROR "A release build refuses uncommitted changes to files that git follows (git status shows them).")
    endif()
endif()

set(text "// Written by cmake/JamomaCommit.cmake at every build.
#pragma once

/** The commit this was built from, with + after it if files had changed since; empty if unknown. */
#define JAMOMA_COMMIT \"${commit}\"
")
set(old "")
if(EXISTS "${OUTPUT}")
    file(READ "${OUTPUT}" old)
endif()
if(NOT old STREQUAL text)
    file(WRITE "${OUTPUT}" "${text}")
endif()
