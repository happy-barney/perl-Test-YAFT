#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_listmethods };

assume_test_yaft_exports expect_listmethods
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_listmethods`)
	=> got { expectation (name => [ q (John) ]) }
	=> expect => <<'END_OF_EXPECTED'
expect_listmethods (
  'name',
  [
    'John'
  ],
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::listmethods`)
	=> got { Test::Deep::listmethods (name => [ q (John) ]) }
	=> expect => <<'END_OF_EXPECTED'
expect_listmethods (
  'name',
  [
    'John'
  ],
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
