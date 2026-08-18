#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::subhashof };

assume_yaft_dump q (dumps expectation `Test::Deep::subhashof`)
	=> got { expectation ({ foo => 1 }) }
	=> expect => <<'END_OF_EXPECTED'
expect_subhash (
  {
    foo => 1
  },
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
