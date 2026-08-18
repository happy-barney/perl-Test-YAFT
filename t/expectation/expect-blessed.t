#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_blessed };

assume_test_yaft_exports expect_blessed
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_blessed`)
	=> got { expectation (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_blessed (
  'Foo',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deel::blessed`)
	=> got { Test::Deep::blessed (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_blessed (
  'Foo',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
