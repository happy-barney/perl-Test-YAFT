#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::reftype };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::reftype`)
	=> got { expectation (q (HASH)) }
	=> expect => <<'END_OF_EXPECTED'
expect_ref_type (
  'HASH',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
