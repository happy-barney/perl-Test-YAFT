#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::Deep;
require Test::YAFT::Cmp;

testing_expectation {
	expect Test::YAFT::Cmp:: (@_)
};

assume_yaft_dump q (Dumper should serialize expectation)
	=> got { expectation (42) }
	=> expect => <<'END_OF_EXPECTED'
expect Test::YAFT::Cmp:: (
  42,
)
END_OF_EXPECTED
	;

check_test q (successful direct expectation)
	=> assumption {
		it q (should pass)
			=> got    => 42
			=> expect => expectation (42)
			;
	}
	=> ok          => 1
	=> actual_ok   => 1
	=> name        => q (should pass)
	;

check_test q (failed direct expectation)
	=> assumption {
		it q (should pass)
			=> got    => 40
			=> expect => expectation (42)
			;
	}
	=> ok          => 0
	=> actual_ok   => 0
	=> name        => q (should pass)
	=> diag        => <<'EXPECTED_DIAG'
+----+-----+----+----------------------------+
| Elt|Got  | Elt|Expected                    |
+----+-----+----+----------------------------+
*   0|40   *   0|expect Test::YAFT::Cmp:: (  *
|    |     *   1|  42,                       *
|    |     *   2|)                           *
+----+-----+----+----------------------------+
Compared $data
   got : '40'
expect : '42'
EXPECTED_DIAG
	;

had_no_warnings;
done_testing;
