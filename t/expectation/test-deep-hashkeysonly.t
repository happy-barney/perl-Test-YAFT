#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::hashkeysonly };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::hashkeysonly`)
	=> got { expectation (q(xxx), q (foo), q (bar)) }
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
