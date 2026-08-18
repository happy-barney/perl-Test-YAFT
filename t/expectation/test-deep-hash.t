#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::hash };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::hash`)
	=> got { expectation ({ foo => 1, bar => 2 }) }
	=> expect => <<'END_OF_EXPECTED'
expect_hash (
  {
    bar => 2,
    foo => 1
  },
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
