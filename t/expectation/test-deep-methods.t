#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::methods };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::methods`)
	=> got { expectation (name => q (John)) }
	=> expect => <<'END_OF_EXPECTED'
expect_methods (
  'name',
  'John',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
