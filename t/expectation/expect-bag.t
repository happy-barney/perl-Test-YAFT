#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_bag };

assume_test_yaft_exports expect_bag
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_bag`)
	=> got { expectation (1, 2, 3) }
	=> expect => <<'END_OF_EXPECTED'
expect_bag (
  1,
  2,
  3,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::bag`)
	=> got { Test::Deep::bag (1, 2, 3) }
	=> expect => <<'END_OF_EXPECTED'
expect_bag (
  1,
  2,
  3,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
