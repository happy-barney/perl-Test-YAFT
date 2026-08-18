#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

assume_yaft_dump q (dumps expectation `Test::Deep::superhashof`)
	=> got { Test::Deep::superhashof ({ foo => 1 }) }
	=> expect => <<'END_OF_EXPECTED'
expect_superhash (
  {
    foo => 1
  },
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
