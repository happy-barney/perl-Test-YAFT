#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::noneof };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::noneof`)
	=> got { expectation (1, 2) }
	=> expect => <<'END_OF_EXPECTED'
expect_none_of (
  1,
  2,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
