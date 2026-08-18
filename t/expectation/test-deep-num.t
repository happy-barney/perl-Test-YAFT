#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::num };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::num` without tolerance)
	=> got { Test::Deep::num (42) }
	=> expect => <<'END_OF_EXPECTED'
expect_num (
  42,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::num` with tolerance)
	=> got { Test::Deep::num (42, 0.1) }
	=> expect => <<'END_OF_EXPECTED'
expect_num (
  42,
  '0.1',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
