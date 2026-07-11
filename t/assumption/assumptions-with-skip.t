#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

check_test q (should skip with contextual skip_reason)
	=> assumption {
		skip_reason { q (contextual reason) };
		skip_when { 1 };
		fail q (should be skipped);
	}
	=> ok          => 1
	=> name        => q ()
	=> reason      => q (contextual reason - should be skipped)
	=> type        => q (skip)
	;

check_test q (should skip with contextual skip_when, without skip_reason)
	=> assumption {
		skip_when { 1 };
		fail q (should be skipped);
	}
	=> ok          => 1
	=> name        => q ()
	=> reason      => q (should be skipped)
	=> type        => q (skip)
	;

check_test q (should not skip when skip_when is false)
	=> assumption {
		skip_reason { q (reason) };
		skip_when { 0 };
		fail q (should fail);
	}
	=> ok          => 0
	=> name        => q (should fail)
	;

check_test q (should skip with assert specific skip_reason)
	=> assumption {
		skip_reason { q (contextual reason) };
		skip_when { 1 };
		assume q (should be skipped)
			=> got => 1
			=> expect => 0
			=> skip_reason { q (specific reason) }
			;
	}
	=> ok          => 1
	=> name        => q ()
	=> reason      => q (specific reason - should be skipped)
	=> type        => q (skip)
	;

check_test q (should skip with assert specific skip_when)
	=> assumption {
		skip_reason { q (contextual reason) };
		skip_when { 0 };
		fail q (should be skipped)
			=> skip_when { 1 }
			;
	}
	=> ok          => 1
	=> name        => q ()
	=> reason      => q (contextual reason - should be skipped)
	=> type        => q (skip)
	;

check_test q (should not skip with assert specific skip_when false)
	=> assumption {
		skip_reason { q (contextual reason) };
		skip_when { 1 };
		fail q (should fail)
			=> skip_when { 0 }
			;
	}
	=> ok          => 0
	=> name        => q (should fail)
	;

check_test q (should skip without skip_reason)
	=> assumption {
		skip_when { 1 };
		fail q (should be skipped);
	}
	=> ok          => 1
	=> name        => q ()
	=> reason      => q (should be skipped)
	=> type        => q (skip)
	;

had_no_warnings;
done_testing;
