#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::superbagof };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::superbagof`)
	=> got { expectation (1, 2) }
	=> expect => <<'END_OF_EXPECTED'
expect_superbag (
  1,
  2,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
