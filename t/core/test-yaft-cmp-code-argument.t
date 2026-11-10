#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::YAFT::Cmp::Code_Argument;

testing_expectation {
	expect Test::YAFT::Cmp::Code_Argument:: (@_)
};

my $sub = sub { 42 };

it q (should expose expected_code)
	=> got    { expectation ($sub)->expected_code }
	=> expect { expect_shallow ($sub) }
	;

it q (should expose expected_values)
	=> got    { expectation ($sub)->expected_values }
	=> expect { [ expect_shallow ($sub) ] }
	;

had_no_warnings;
done_testing;
