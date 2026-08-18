#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

package Testing::Test::Deep::Comparator { }
package Testing::Custom::Comparator { }
package Testing::Dual::Comparator { }

subtest q (class dumper - Test::Deep::Cmp) => sub {
	Test::YAFT::Dumper->register_class_dumper (Testing::Test::Deep::Comparator::);

	assume_yaft_dump q (class registered with default Test::Deep::Cmp behaviour)
		=> got { new Testing::Test::Deep::Comparator:: (q (Foo)) }
		=> expect => <<'END_OF_EXPECTED'
new Testing::Test::Deep::Comparator:: (
  'Foo',
)
END_OF_EXPECTED
		;

	Test::YAFT::Dumper->register_class_dumper (
		Testing::Test::Deep::Comparator::,
		builder => q (build_comparator),
	);

	assume_yaft_dump q (class (re-)registered with builder)
		=> got { new Testing::Test::Deep::Comparator:: (q (Foo)) }
		=> expect => <<'END_OF_EXPECTED'
build_comparator (
  'Foo',
)
END_OF_EXPECTED
		;
};

subtest q (class dumper - computed builder) => sub {
	Test::YAFT::Dumper->register_class_dumper (
		q (Testing::Dual::Comparator),
		builder => sub {
			my ($value, $args) = @_;
			return $value->{val}
				? (q (expect_true),  sub { () })
				: (q (expect_false), sub { () })
				;
		},
	);

	assume_yaft_dump q (dump true)
		=> got { new Testing::Dual::Comparator:: (1) }
		=> expect => q (expect_true ())
		;

	assume_yaft_dump q (dump false)
		=> got { new Testing::Dual::Comparator:: (0) }
		=> expect => q (expect_false ())
		;
};

subtest q (class dumper - args builder) => sub {
	Test::YAFT::Dumper->register_class_dumper (
		q (Testing::Custom::Comparator),
		args => sub {
			my ($dumper, $value) = @_;
			return (q (key) => $value->{key}, q (value) => $value->{value});
		},
	);

	assume_yaft_dump q (dump custom comparator)
		=> got { Testing::Custom::Comparator->new (key => q (foo), value => q (bar)) }
		=> expect => <<'END_OF_EXPECTED'
new Testing::Custom::Comparator:: (
  'key',
  'foo',
  'value',
  'bar',
)
END_OF_EXPECTED
		;
};

had_no_warnings;
done_testing;

package Testing::Test::Deep::Comparator {
	use parent qw (Test::Deep::Cmp);

	sub init {
		my ($self, $value) = @_;

		$self->{val} = $value;
	}
}

package Testing::Custom::Comparator {
	sub new {
		my ($class, %args) = @_;

		bless {
			key   => $args{key},
			value => $args{value},
		}, $class;
	}
}

package Testing::Dual::Comparator {
	use parent qw (Test::Deep::Cmp);

	sub init {
		my ($self, $value) = @_;

		$self->{val} = $value ? 1 : 0;
	}
}

