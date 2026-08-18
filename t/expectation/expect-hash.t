#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_hash };

assume_test_yaft_exports expect_hash
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_hash`)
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

assume_yaft_dump q (dumps expectation `Test::Deep::hash`)
	=> got { Test::Deep::hash ({ foo => 1, bar => 2 }) }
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
