// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org

/**
 * @file cue_script_test.cpp
 * @brief Unit tests for cue scripts: the reader and the player (docs/inventory/cue_script.md).
 */

#include <catch2/catch_test_macros.hpp>

#include <string>
#include <vector>

#include "jamoma/cue_script.hpp"

using jamoma::Atom;
using jamoma::CueScript;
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
