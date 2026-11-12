
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Expect {
	use parent qw (Test::YAFT::Cmp);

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

Just different name for L<Test::YAFT::Cmp>.

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

