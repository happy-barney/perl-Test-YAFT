#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

testing_expectation { &expect_re };

assume_test_yaft_exports expect_re
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default expectations]]
	;

assume_yaft_dump q (dumps expectation `expect_re` with regexp only)
	=> got { expectation (qr (foo)) }
	=> expect => <<'END_OF_EXPECTED'
expect_re (
  qr/foo/u,
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `expect_re` with capture groups)
	=> got { expectation (qr (foo), [1, 2]) }
	=> expect => <<'END_OF_EXPECTED'
expect_re (
  qr/foo/u,
  [
    1,
    2
  ],
)
END_OF_EXPECTED
	;

assume_yaft_dump q (dumps expectation `expect_re` with capture groups and flags)
	=> got { expectation (qr (foo), [1, 2], q (g)) }
	=> expect => <<'END_OF_EXPECTED'
expect_re (
  qr/foo/u,
  [
    1,
    2
  ],
  'g',
)
END_OF_EXPECTED
	;

had_no_warnings;
done_testing;
