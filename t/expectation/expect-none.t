#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_none };

assume_test_yaft_exports expect_none
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_none`)
	=> got { expectation (1, 2) }
	=> expect => <<'END_OF_EXPECTED'
expect_none (
  1,
  2,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::none`)
	=> got { Test::Deep::none (1, 2) }
	=> expect => <<'END_OF_EXPECTED'
expect_none (
  1,
  2,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
