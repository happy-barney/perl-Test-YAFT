#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

assume_test_yaft_exports todo
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default utils helpers]]
	;

check_test q (should recognise compatible TODO reason)
	=> assumption {
		local our $TODO = q (compatible reason);
		fail q (should just fail);
	}
	=> ok          => 1
	=> actual_ok   => 0
	=> name        => q (should just fail)
	=> reason      => q (compatible reason)
	=> type        => q (todo)
	;

check_test q (should recognise contextual TODO reason)
	=> assumption {
		todo { q (contextual reason) };
		fail q (should just fail);
	}
	=> ok          => 1
	=> actual_ok   => 0
	=> name        => q (should just fail)
	=> reason      => q (contextual reason)
	=> type        => q (todo)
	;

check_test q (should recognise assert specific TODO reason)
	=> assumption {
		todo { q (contextual reason) };
		assume q (should just fail)
			=> got => 1
			=> expect => 0
			=> todo { q (specific reason) }
			;
	}
	=> ok          => 1
	=> actual_ok   => 0
	=> name        => q (should just fail)
	=> reason      => q (specific reason)
	=> type        => q (todo)
	=> diag        => <<'EXPECTED_DIAG'
+---+-----+----------+
| Ln|Got  |Expected  |
+---+-----+----------+
*  1|1    |0         *
+---+-----+----------+
EXPECTED_DIAG
	;

had_no_warnings;
done_testing;
