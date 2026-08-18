#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_hash_keys };

assume_test_yaft_exports expect_hash_keys
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `export_hash_keys`)
	=> got { expectation (q(xxx), q (foo), q (bar)) }
	=> expect => <<'END_OF_EXPECTED'
expect_hash_keys (
  'xxx',
  'foo',
  'bar',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::hashkeys`)
	=> got { Test::Deep::hashkeys (q(xxx), q (foo), q (bar)) }
	=> expect => <<'END_OF_EXPECTED'
expect_hash_keys (
  'bar',
  'foo',
  'xxx',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
