#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::arraylength };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::arraylength`)
	=> got { expectation (3) }
	=> expect => <<'END_OF_EXPECTED'
expect_array_length (
  3,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
