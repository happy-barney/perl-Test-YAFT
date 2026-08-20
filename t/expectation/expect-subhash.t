#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_subhash };

assume_test_yaft_exports expect_subhash
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_subhash`)
	=> got { expectation (foo => 1) }
	=> expect => <<'END_OF_EXPECTED'
expect_subhash (
  'foo',
  1,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
