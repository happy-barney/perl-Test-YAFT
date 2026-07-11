
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Argument::Skip_When {
	use parent q (Test::YAFT::Argument::Scalar);

	use mro;

	use Context::Singleton;

	use constant argument_name => q (skip_when);
	use constant singleton     => \ __PACKAGE__;

	sub evaluate {
		my ($self) = @_;

		return
			unless my $when = Test::YAFT::arranged (singleton)
			;

		return $when->();
	}

	sub resolve {
		my ($self) = @_;

		unless (exists $self->{resolved}) {
			die q (skip condition already specified in current context)
				if is_deduced singleton
				;

			$self->{resolved} //= proclaim singleton (), $self->{code};
		}

		$self->{resolved};
	}

	sub DESTROY {
		my ($self) = @_;

		$self->resolve;
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Argument::Skip_When - Internals behind skip_when { } block

=head1 SYNOPSIS

	use Test::YAFT;

	skip_when { ... };

	assume q (...)
		=> skip_when { ... }
        ...
		;

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

