
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Expect {
	use parent qw (Test::YAFT::Cmp);

	require Scalar::Util;
	require Test::Deep;

	require Test::YAFT::Expect::Complement;

	sub _create_complement {
		my ($self) = @_;

		return Test::YAFT::Expect::Complement::->new ($self);
	}

	sub _yaft_complement :lvalue {
		my ($self) = @_;

		$self->data->{yaft_complement};
	}

	sub __dump_yaft {
		my ($self, $dumper, $name) = @_;

		$dumper->_dump_class ($self, $name, {
			builder => $self->__dump_yaft_builder ($dumper),
			args    => $self->__dump_yaft_args ($dumper),
		})
	}

	sub __dump_yaft_args {
		\ &Test::YAFT::Dumper::test_deep_single_argument
	}

	sub __dump_yaft_builder {
		my ($self) = @_;

		my $class = Scalar::Util::blessed ($self);

		return qq (expect ${class}::),
	}

	sub expect {
		my $class = shift;

		return $class->new (@_);
	}

	sub is_complement {
		my ($self) = @_;

		return $self->_yaft_complement;
	}

	sub render_exp {
		my ($self) = @_;

		return $self->SUPER::renderExp;
	}

	sub render_exp_complement {
		my ($self) = @_;

		return q (Different value than: ) . $self->_render_exp;
	}

	sub render_got {
		my ($self, $got) = @_;

		return $self->SUPER::renderGot ($got);
	}

	sub renderExp {
		my ($self) = @_;

		return $self->render_exp;
	}

	sub renderGot {
		my ($self, $got) = @_;

		return $self->render_got ($got);
	}

	sub shallow {
		my ($self, $expectation) = @_;

		return Test::YAFT::expect_shallow ($expectation);
	}

	1;
}

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Expect - Base class for complement-aware single-value expectations

=head1 SYNOPSIS

	package My::Expectation {
		use parent qw (Test::YAFT::Expect);

		sub descend {
			my ($self, $got) = @_;

			return $self->_val ~~ $got;
		}

		sub render_exp {
			my ($self) = @_;

            return q (***) . $self->_render_value ($self->_val) . q (***);
		}

		sub render_exp_complement {
			my ($self) = @_;

            return q (!!!) . $self->_render_value ($self->_val) . q (!!!);
		}
	}

=head1 DESCRIPTION

C<Test::YAFT::Expect> is expectation base class with support for better detection
and diagnostics of L<Test::YAFT> features.

It still extends L<Test::Deep::Cmp>,

=over

=item translates L<Test::Deep>'s camel-case API into snake-case

=item add capability to recognise complement expectation

=back

=head2 Complement contract

Complement expectation is signalled via stack instead of via creating new class.

Flag value is accessible via L</is_complement> method.

=head2 Methods

=head3 descend

Provides L<Test::YAFT::Cmp/descend> behaviour but complement expectation negates result.

=head3 is_complement

Returns C<true> when this expectation is negated.

Value is not available directly via instance but is distributed via stack. It is populated
right before calling L</descend>.

=head3 render_exp

Snake case provider of L<Test::Deep>'s C<renderExp> interface.

=head3 render_exp_complement

Called instead of C<render_exp> for complement expectations.

=head3 render_got

Snake case provider of L<Test::Deep>'s C<renderGot> interface.

=head3 shallow

	$self->shallow ($expectation)

Returns a shallow expectation for C<$expectation>, preventing looking inside
provided expectation.

See L<expect_shallow|Test::YAFT/expect_shallow> or L<shallow|Test::Deep/shallow> for more.

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

