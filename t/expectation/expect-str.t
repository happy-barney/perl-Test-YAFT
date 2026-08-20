#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_str };

assume_test_yaft_exports expect_str
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_str`)
	=> got { expectation (q (hello)) }
	=> expect => <<'END_OF_EXPECTED'
expect_str (
  'hello',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
