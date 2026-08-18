#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_isa };

assume_test_yaft_exports expect_isa
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_isa`)
	=> got { expectation (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_isa (
  'Foo',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::Isa`)
	=> got { Test::Deep::Isa (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_isa (
  'Foo',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
