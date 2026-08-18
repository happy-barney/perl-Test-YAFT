#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::regexpmatches };

assume_test_yaft_exports expect_regexp_matches
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::regexpmatches`)
	=> got { expectation ([1, 2], qr (foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_regexp_matches (
  [
    1,
    2
  ],
  qr/foo/u,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
