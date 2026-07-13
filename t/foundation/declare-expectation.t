#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

BEGIN {
	Test::YAFT::declare_expectation (
		expect_uuid
		=> isa            => Test::YAFT::EXPECTATION_WITH_NO_ARGUMENTS
		=> descend        => sub {
			my ($self, $got) = @_;
			$got =~ m (
				^ (?&N){8} [-] (?&N){4} [-] (?&N){4} [-] (?&N){4} [-] (?&N){12} $
				(?(DEFINE) (?<N> [0-9a-fA-F]))
			)x;
		}
		=> renderExp      => sub { q (UUID) },
	);
}

assume_test_yaft_exports declare_expectation
	=> by_default => 0
	=> on_demand  => 1
	=> by_tag     => [qw [all foundations plumbings]]
	;

assume_yaft_dump q (dumps declared expectation 'expect_uuid')
	=> got    => expect_uuid ()
	=> expect => <<'END_OF_EXPECTED'
expect_uuid ()
END_OF_EXPECTED
	;

check_test q (declared expectation 'expect_uuid' accepts valid uuid)
	=> assumption {
		it q (should pass with valid uuid)
			=> got    => q (550e8400-e29b-41d4-a716-446655440000)
			=> expect => expect_uuid
			;
	}
	=> ok          => 1
	=> actual_ok   => 1
	=> name        => q (should pass with valid uuid)
	;

check_test q (declared expectation 'expect_uuid' rejects non-uuid values)
	=> assumption {
		it q (should fail with non-uuid)
			=> got    => q (not-a-uuid)
			=> expect => expect_uuid
			;
	}
	=> ok          => 0
	=> actual_ok   => 0
	=> name        => q (should fail with non-uuid)
	=> diag        => <<'EXPECTED_DIAG'
+----+--------------+----------------+
| Elt|Got           |Expected        |
+----+--------------+----------------+
*   0|'not-a-uuid'  |expect_uuid ()  *
+----+--------------+----------------+
Compared $data
   got : 'not-a-uuid'
expect : UUID
EXPECTED_DIAG
	;

assume q ('declare_expectation' returns expectation name)
	=> expect => q (expect_test_return_value)
	=> got {
		Test::YAFT::declare_expectation (
			expect_test_return_value
			=> isa       => Test::YAFT::EXPECTATION_WITH_NO_ARGUMENTS
			=> descend   => sub { 1 }
			=> renderExp => sub { q (test) }
		)
	};

had_no_warnings;
done_testing;
