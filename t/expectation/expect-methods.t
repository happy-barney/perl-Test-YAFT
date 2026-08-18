#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_methods };

assume_test_yaft_exports expect_methods
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_methods`)
	=> got { expectation (name => q (John)) }
	=> expect => <<'END_OF_EXPECTED'
expect_methods (
  'name',
  'John',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::methods`)
	=> got { Test::Deep::methods (name => q (John)) }
	=> expect => <<'END_OF_EXPECTED'
expect_methods (
  'name',
  'John',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
