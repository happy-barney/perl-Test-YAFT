#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &Test::Deep::ignore };

assume_yaft_dump q (dumps expectation `Test::Deep::ignore`)
	=> got { expectation }
	=> expect => <<'END_OF_EXPECTED'
ignore ()
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
