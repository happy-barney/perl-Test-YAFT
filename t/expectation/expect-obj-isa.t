#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_obj_isa };

assume_test_yaft_exports expect_obj_isa
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_obj_isa`)
	=> got { expectation (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_obj_isa (
  'Foo',
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `Test::Deep::obj_isa`)
	=> got { Test::Deep::obj_isa (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_obj_isa (
  'Foo',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
