#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_scalarref };

assume_test_yaft_exports expect_scalarref
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_scalarref`)
	=> got { expectation (42) }
	=> expect => <<'END_OF_EXPECTED'
expect_scalarref (
  42,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::scalref`)
	=> got { Test::Deep::scalref (42) }
	=> expect => <<'END_OF_EXPECTED'
expect_scalarref (
  42,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
