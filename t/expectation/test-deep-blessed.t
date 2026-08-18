#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::blessed };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::blessed`)
	=> got { expectation (q (Foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_blessed (
  'Foo',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
