#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_array_length_only };

assume_test_yaft_exports expect_array_length_only
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_array_length_only`)
	=> got { expectation (3) }
	=> expect => <<'END_OF_EXPECTED'
expect_array_length_only (
  3,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::array_length_only`)
	=> got { Test::Deep::arraylengthonly (3) }
	=> expect => <<'END_OF_EXPECTED'
expect_array_length_only (
  3,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
