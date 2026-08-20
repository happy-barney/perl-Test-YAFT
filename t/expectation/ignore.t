#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &ignore };

assume_test_yaft_exports ignore
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `ignore`)
	=> got { expectation }
	=> expect => <<'END_OF_EXPECTED'
ignore ()
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
