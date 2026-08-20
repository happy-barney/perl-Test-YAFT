#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_superhash_of };

assume_test_yaft_exports expect_superhash_of
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_superhash_of`)
	=> got { expectation (foo => 1) }
	=> expect => <<'END_OF_EXPECTED'
expect_superhash_of (
  'foo',
  1,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
