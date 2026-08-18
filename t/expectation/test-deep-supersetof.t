#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

assume_yaft_dump q (dumps expectation `Test::Deep::superset`)
	=> got { Test::Deep::supersetof (1, 2) }
	=> expect => <<'END_OF_EXPECTED'
expect_superset (
  1,
  2,
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
