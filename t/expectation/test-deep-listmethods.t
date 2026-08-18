#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::listmethods };

assume_yaft_dump q (Test::YAFT::Dumper dumps expectation `Test::Deep::listmethods`)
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

had_no_warnings;
done_testing;
