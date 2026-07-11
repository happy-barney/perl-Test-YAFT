
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Argument::Todo {
	use parent q (Test::YAFT::Argument::Scalar);

	use mro;

	use Context::Singleton;

	use constant argument_name => q (todo);
	use constant singleton     => \ __PACKAGE__;

	sub reason {
		my ($self) = @_;

		return Test::YAFT::arranged (singleton);
	}

	sub resolve {
		my ($self) = @_;

		unless (exists $self->{resolved}) {
			die q (TODO reason already specified in current context)
				if is_deduced singleton
				;

			$self->{resolved} //= proclaim singleton, $self->next::method;
		}

		$self->{resolved};
	}

	sub DESTROY {
		my ($self) = @_;

		$self->resolve
			unless exists $self->{resolved}
			;
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Argument::Todo - Internals behind todo { } block

=head1 SYNOPSIS

	use Test::YAFT;

	todo { q (reason) };

	assume q (...)
		=> todo { q (reason) }
        ...
		;

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

