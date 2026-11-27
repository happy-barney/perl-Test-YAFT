#!/usr/bin/env perl

use v5.14;
use warnings;

use Test::Load::Helper;

require Test::YAFT::Arguments;

package Testing::Argument::Items {
	use parent q (Test::YAFT::Argument::Array);

	use constant argument_name => q (items);
}

sub arguments {
	Test::YAFT::Arguments::->new (@_);
}

sub parse_arguments (&) {
	my ($code) = @_;

	got { Test::YAFT::Arguments::->new ($code->()) };
}

assume q (recognizes plain key/value pairs)
	=> parse_arguments { foo => 1, bar => 2 }
	=> expect => expect_methods
		[ resolve => q (foo) ] => 1,
		[ resolve => q (bar) ] => 2,
	;

assume q (should collect scalar block argument unresolved)
	=> got    { arguments (got { 42 })->args->{got} }
	=> expect => expect_isa (q (Test::YAFT::Argument::Got))
	;

it q (should resolve scalar block argument)
	=> got    { arguments (got { 42 })->resolve (q (got)) }
	=> expect => 42
	;

it q (should collect multiple array block arguments in order, unresolved)
	=> got    {
		arguments (
			Testing::Argument::Items::->new (sub { 1 }),
			Testing::Argument::Items::->new (sub { 2 }),
		)->args->{items}
	}
	=> expect => [ expect_isa (q (Testing::Argument::Items)), expect_isa (q (Testing::Argument::Items)) ]
	;

it q (should resolve array block arguments in order)
	=> got    {
		arguments (
			Testing::Argument::Items::->new (sub { 1 }),
			Testing::Argument::Items::->new (sub { 2 }),
		)->resolve (q (items))
	}
	=> expect => [1, 2]
	;

it q (should pass plain values through unresolved)
	=> got    { arguments (expect => 42)->resolve (q (expect)) }
	=> expect => 42
	;

it q (should return undef when resolving a missing argument)
	=> got    { arguments ()->resolve (q (missing)) }
	=> expect => undef
	;

it q (should cache resolved value, only invoking the block once)
	=> got    {
		my $calls = 0;
		my $arguments = arguments (got { $calls++; 42 });

		$arguments->resolve (q (got));
		$arguments->resolve (q (got));

		$calls;
	}
	=> expect => 1
	;

it q (should wrap with_* sugar into an arrange argument)
	=> got    { arguments (with_foo => q (bar))->args->{arrange} }
	=> expect => [ expect_isa (q (Test::YAFT::Argument::Arrange)) ]
	;

it q (should die on unrecognized blessed argument)
	=> got    { arguments (bless {}, q (Testing::Unrelated)) }
	=> throws => expect_re (qr (not recognized))
	;

had_no_warnings;
done_testing;
