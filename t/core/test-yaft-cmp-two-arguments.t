#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::YAFT::Cmp::Two_Arguments;

testing_expectation {
	expect Test::YAFT::Cmp::Two_Arguments:: (@_)
};

assume_yaft_dump q (Dumper should dump expectation)
	=> got    { expectation (10, 20) }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp::Two_Arguments:: (
  10,
  20,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (Dumper should dump expectation created with exceeding arguments)
	=> got    { expectation (10, 20, 30) }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp::Two_Arguments:: (
  10,
  20,
)
END_OF_EXPECTED
	;

it q (should expose expected_value_1)
	=> got    { expectation (10, 20)->expected_value_1 }
	=> expect { 10 }
	;

it q (should expose expected_value_2)
	=> got    { expectation (10, 20)->expected_value_2 }
	=> expect { 20 }
	;

it q (should expose expected_values)
	=> got    { expectation (10, 20)->expected_values }
	=> expect { [10, 20] }
	;

had_no_warnings;
done_testing;
