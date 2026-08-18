#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::scalref };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::scalref`)
	=> got { expectation (42) }
	=> expect => <<'END_OF_EXPECTED'
expect_scalarref (
  42,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
