#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::YAFT::Cmp::Single_Argument;

testing_expectation {
	expect Test::YAFT::Cmp::Single_Argument:: (@_)
};

assume_yaft_dump q (Dumper should dump expectation)
	=> got    { expectation (42) }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp::Single_Argument:: (
  42,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (Dumper should dump expectation created with exceeding arguments)
	=> got    { expectation (42, 67, 99) }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp::Single_Argument:: (
  42,
)
END_OF_EXPECTED
	;

it q (should expose expected_value)
	=> got    { expectation (42)->expected_value }
	=> expect { 42 }
	;

it q (should expose expected_values)
	=> got    { expectation (42)->expected_values }
	=> expect { [42] }
	;

had_no_warnings;
done_testing;
