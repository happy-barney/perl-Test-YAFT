#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::YAFT::Cmp::No_Arguments;

testing_expectation {
	expect Test::YAFT::Cmp::No_Arguments:: (@_)
};

assume_yaft_dump q (Dumper should dump expectation)
	=> got { expectation () }
	=> expect => q (expect Test::YAFT::Cmp::No_Arguments:: ())
	;

assume_yaft_dump q (Dumper should dump expectation created with exceeding arguments)
	=> got { expectation (1, 2, 3) }
	=> expect => q (expect Test::YAFT::Cmp::No_Arguments:: ())
	;

had_no_warnings;
done_testing;
