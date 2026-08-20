#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_superset_of };

assume_test_yaft_exports expect_superset_of
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_superset_of`)
	=> got { expectation (1, 2) }
	=> expect => <<'END_OF_EXPECTED'
expect_superset_of (
  1,
  2,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
