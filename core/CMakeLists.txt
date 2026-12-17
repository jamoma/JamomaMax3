# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

# The core library: Max-free C++20, shared by every external through one copy of the binary.
add_library(jamoma_core SHARED
    src/version.cpp
    src/registry.cpp
    src/atom.cpp
    src/address.cpp
    src/namespace.cpp
    src/clip.cpp
    src/command.cpp
    src/data.cpp
    src/dataspace.cpp
    src/ramp.cpp
    src/model.cpp
    src/preset.cpp
    src/preset_files.cpp
    src/model_page.cpp
    src/inspector.cpp
    src/remote.cpp
    src/explorer.cpp
    src/namespace_menu.cpp
    src/receiver.cpp
    src/sender.cpp
    src/function_library.cpp
    src/mapper.cpp
    src/explore.cpp
    src/cue.cpp
    src/cue_script.cpp
    src/words.cpp
    src/slider.cpp
    src/readable_colours.cpp
    src/array_name.cpp
    src/data_array.cpp
    src/remote_array.cpp
    src/osc_tools.cpp
    src/explore_filter.cpp
    src/route_search.cpp
    src/audio/ramped.cpp
    src/audio/shared_signal.cpp
    src/audio/ports.cpp
    src/audio/amenities.cpp
    src/audio/receive.cpp
    src/audio/send.cpp
    src/audio/dc_blocker.cpp
    src/audio/switches.cpp
    src/audio/crossfade.cpp
    src/audio/panorama.cpp
    src/audio/overdrive.cpp
    src/running_stats.cpp
    src/audio/limiter.cpp
    src/video/amenities.cpp)
add_library(jamoma::core ALIAS jamoma_core)
target_include_directories(jamoma_core PUBLIC include)
target_compile_definitions(jamoma_core PRIVATE JAMOMA_CORE_BUILDING)
# The shared library goes into the Max package, where every external finds it through its rpath.
set_target_properties(jamoma_core PROPERTIES
    LIBRARY_OUTPUT_DIRECTORY "$<1:${JAMOMA_PACKAGE_DIR}/support>"
    RUNTIME_OUTPUT_DIRECTORY "$<1:${JAMOMA_PACKAGE_DIR}/support>")

# Unit tests (Catch2, no Max needed).
include(FetchContent)
FetchContent_Declare(Catch2
    GIT_REPOSITORY https://github.com/catchorg/Catch2.git
    GIT_TAG v3.8.1)
FetchContent_MakeAvailable(Catch2)
list(APPEND CMAKE_MODULE_PATH ${catch2_SOURCE_DIR}/extras)
include(Catch)

add_executable(jamoma_core_tests
    tests/version_test.cpp
    tests/registry_test.cpp
    tests/atom_test.cpp
    tests/address_test.cpp
    tests/namespace_test.cpp
    tests/clip_test.cpp
    tests/command_test.cpp
    tests/data_test.cpp
    tests/dataspace_test.cpp
    tests/ramp_test.cpp
    tests/model_test.cpp
    tests/preset_test.cpp
    tests/preset_files_test.cpp
    tests/preset_state_test.cpp
    tests/preset_unsaved_test.cpp
    tests/model_page_test.cpp
    tests/inspector_test.cpp
    tests/remote_test.cpp
    tests/explorer_test.cpp
    tests/namespace_menu_test.cpp
    tests/receiver_test.cpp
    tests/sender_test.cpp
    tests/ui_grid_test.cpp
    tests/ui_header_test.cpp
    tests/function_library_test.cpp
    tests/mapper_test.cpp
    tests/explore_nodes_test.cpp
    tests/cue_test.cpp
    tests/cue_script_test.cpp
    tests/slider_test.cpp
    tests/readable_colours_test.cpp
    tests/array_name_test.cpp
    tests/data_array_test.cpp
    tests/remote_array_test.cpp
    tests/osc_tools_test.cpp
    tests/explore_filter_test.cpp
    tests/route_search_test.cpp
    tests/audio_ramped_test.cpp
    tests/audio_shared_signal_test.cpp
    tests/audio_ports_test.cpp
    tests/audio_amenities_test.cpp
    tests/video_amenities_test.cpp
    tests/audio_receive_test.cpp
    tests/audio_crossfade_test.cpp
    tests/audio_send_test.cpp
    tests/audio_effects_test.cpp
    tests/running_stats_test.cpp
    tests/audio_limiter_test.cpp)
target_link_libraries(jamoma_core_tests PRIVATE jamoma::core Catch2::Catch2WithMain)
target_compile_definitions(jamoma_core_tests PRIVATE JAMOMA_TEST_DATA="${CMAKE_CURRENT_SOURCE_DIR}/tests/data")
# The registry must outlive static destruction (its own executable, checked through its exit code).
add_executable(registry_exit_test tests/registry_exit_test.cpp)
target_link_libraries(registry_exit_test PRIVATE jamoma::core)
add_test(NAME registry_outlives_static_destruction COMMAND registry_exit_test)
if(WIN32)
    # It finds jamoma_core.dll only through PATH too. Without this it passes only in a ctest run that happens to discover the tests below,
    # which leaves their DL_PATHS in the PATH of ctest itself; otherwise Windows shows a "DLL not found" dialog.
    set_tests_properties(registry_outlives_static_destruction PROPERTIES
        ENVIRONMENT_MODIFICATION "PATH=path_list_prepend:${JAMOMA_PACKAGE_DIR}/support")
endif()

# PRE_TEST: discover at ctest time, because the Xcode generator signs the binary only after post-build steps run.
# DL_PATHS: on Windows the test executable finds jamoma_core.dll only through PATH (there is no rpath).
catch_discover_tests(jamoma_core_tests DISCOVERY_MODE PRE_TEST
    DL_PATHS "${JAMOMA_PACKAGE_DIR}/support")
