#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::YAFT::Cmp::List_Arguments;

testing_expectation {
	expect Test::YAFT::Cmp::List_Arguments:: (@_)
};

assume_yaft_dump q (Dumper should dump expectation without arguments)
	=> got    { expectation () }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp::List_Arguments:: ()
END_OF_EXPECTED
	;

assume_yaft_dump q (Dumper should dump expectation)
	=> got    { expectation (1, 2, 3) }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp::List_Arguments:: (
  1,
  2,
  3,
)
END_OF_EXPECTED
	;

it q (should expose expected_values)
	=> got    { expectation (1, 2, 3)->expected_values }
	=> expect { [1, 2, 3] }
	;

had_no_warnings;
done_testing;
