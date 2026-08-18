#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::scalarrefonly };

assume_test_yaft_exports expect_scalarref_only
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::scalarrefonly`)
	=> got { expectation (42) }
	=> expect => <<'END_OF_EXPECTED'
expect_scalarref_only (
  42,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
