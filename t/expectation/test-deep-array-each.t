#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::array_each };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::array_each`)
	=> got { expectation (1) }
	=> expect => <<'END_OF_EXPECTED'
expect_array_each (
  1,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
