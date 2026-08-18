#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::arraylengthonly };

assume_yaft_dump q (dumps expectation `Test::Deep::arraylengthonly`)
	=> got { expectation (3) }
	=> expect => <<'END_OF_EXPECTED'
expect_array_length_only (
  3,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
