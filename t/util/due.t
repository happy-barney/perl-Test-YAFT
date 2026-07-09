#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

assume_test_yaft_exports due_message
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default utils helpers]]
	;

assume_test_yaft_exports due_when
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default utils helpers]]
	;

assume_test_yaft_exports due_reason
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default utils helpers]]
	;

assume_test_yaft_exports due_to
	=> by_default => 1
	=> on_demand  => 1
	=> by_tag     => [qw [all default utils helpers]]
	;

use Test::YAFT;

subtest q (due_message) => sub {
	my $due = due_message { q (test message) };

	it q (should return Due object)
		=> got    { ref $due }
		=> expect => q (Test::YAFT::Due)
		;

	it q (should have always-true when)
		=> got    { $due->when->() }
		=> expect => 1
		;

	it q (should have provided message)
		=> got    { $due->message }
		=> expect => q (test message)
		;

	it q (should resolve to message via context)
		=> got    { $due->context->resolve }
		=> expect => q (test message)
		;
};

subtest q (due_when) => sub {
	my $condition = 0;
	my $due = due_when { $condition };

	it q (should return Due object)
		=> got    { ref $due }
		=> expect => q (Test::YAFT::Due)
		;

	it q (should have empty message)
		=> got    { $due->message }
		=> expect => q ()
		;

	it q (should resolve to undef when condition is false)
		=> got    { $due->context->resolve }
		=> expect => undef
		;

	$condition = 1;

	it q (should resolve to empty string when condition is true)
		=> got    { $due->context->resolve }
		=> expect => q ()
		;
};

subtest q (chaining due_when and due_message) => sub {
	my $condition = 0;
	my $due = due_when { $condition } ->due_message { q (chained message) };

	it q (should have chained message)
		=> got    { $due->message }
		=> expect => q (chained message)
		;

	it q (should resolve to undef when condition is false)
		=> got    { $due->context->resolve }
		=> expect => undef
		;

	$condition = 1;

	it q (should resolve to message when condition is true)
		=> got    { $due->context->resolve }
		=> expect => q (chained message)
		;
};

subtest q (due_reason and due_to) => sub {
	due_reason { test_reason => due_message { q (reason message) } };

	my $due = due_to { q (test_reason) };

	it q (should retrieve stored reason)
		=> got    { ref $due }
		=> expect => q (Test::YAFT::Due)
		;

	it q (should have correct message)
		=> got    { $due->message }
		=> expect => q (reason message)
		;

	it q (should resolve to message)
		=> got    { $due->context->resolve }
		=> expect => q (reason message)
		;
};

subtest q (due_to with non-existent reason) => sub {
	my $error;
	eval {
		due_to { q (nonexistent_reason) };
	};
	$error = $@;

	it q (should die with error)
		=> got    { $error }
		=> expect => expect_re (qr (Due reason 'nonexistent_reason' not found))
		;
};

subtest q (OR operator) => sub {
	my $cond1 = 0;
	my $cond2 = 0;

	my $due1 = due_when { $cond1 } ->due_message { q (first) };
	my $due2 = due_when { $cond2 } ->due_message { q (second) };

	my $or_due = $due1 | $due2;

	it q (should resolve to undef when both conditions are false)
		=> got    { $or_due->context->resolve }
		=> expect => undef
		;

	$cond1 = 1;

	it q (should resolve to first message when first condition is true)
		=> got    { $or_due->context->resolve }
		=> expect => q (first)
		;

	$cond1 = 0;
	$cond2 = 1;

	it q (should resolve to second message when second condition is true)
		=> got    { $or_due->context->resolve }
		=> expect => q (second)
		;

	$cond1 = 1;

	it q (should resolve to first message when both conditions are true)
		=> got    { $or_due->context->resolve }
		=> expect => q (first)
		;
};

subtest q (AND operator) => sub {
	my $cond1 = 0;
	my $cond2 = 0;

	my $due1 = due_when { $cond1 } ->due_message { q (first) };
	my $due2 = due_when { $cond2 } ->due_message { q (second) };

	my $and_due = $due1 & $due2;

	it q (should resolve to undef when both conditions are false)
		=> got    { $and_due->context->resolve }
		=> expect => undef
		;

	$cond1 = 1;

	it q (should resolve to undef when only first condition is true)
		=> got    { $and_due->context->resolve }
		=> expect => undef
		;

	$cond1 = 0;
	$cond2 = 1;

	it q (should resolve to undef when only second condition is true)
		=> got    { $and_due->context->resolve }
		=> expect => undef
		;

	$cond1 = 1;
	$cond2 = 1;

	it q (should resolve to combined message when both conditions are true)
		=> got    { $and_due->context->resolve }
		=> expect => q (first second)
		;
};

had_no_warnings;
done_testing;
