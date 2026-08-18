#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_hash_keys_only };

assume_test_yaft_exports expect_hash_keys_only
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_hash_keys_only`)
	=> got { expectation (q(xxx), q (foo), q (bar)) }
	=> expect => <<'END_OF_EXPECTED'
expect_hash_keys_only (
  'xxx',
  'foo',
  'bar',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::hashkeysonly`)
	=> got { Test::Deep::hashkeysonly (q(xxx), q (foo), q (bar)) }
	=> expect => <<'END_OF_EXPECTED'
expect_hash_keys_only (
  'bar',
  'foo',
  'xxx',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
