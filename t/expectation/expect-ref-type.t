#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_ref_type };

assume_test_yaft_exports expect_ref_type
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_ref_type`)
	=> got { expectation (q (HASH)) }
	=> expect => <<'END_OF_EXPECTED'
expect_ref_type (
  'HASH',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::ref_type`)
	=> got { Test::Deep::reftype (q (HASH)) }
	=> expect => <<'END_OF_EXPECTED'
expect_ref_type (
  'HASH',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
