
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Arguments {
	require Ref::Util;
	require Safe::Isa;
	require Scalar::Util;

	require Test::YAFT::Argument;
	require Test::YAFT::Argument::Arrange;

	sub _parse_arguments {
		my (@args) = @_;
		my %args;

		while (@args) {
			my $key = shift @args;

			if (Scalar::Util::blessed ($key)) {
				$key->set_argument (\ %args), next
					if $key->isa (Test::YAFT::Argument::)
					;

				die qq (Ref ${\ ref $key } not recognized);
			}

			my $value = shift @args;

			if (my ($property) = $key =~ m (^ with [_] (.*) $)x) {
				unshift @args, Test::YAFT::Argument::Arrange::->new (sub { $property => $value });
				next;
			}

			$args{$key} = $value;
		}

		return %args;
	}

	sub _resolve_assumption_argument {
		my ($argument) = @_;

		return $argument->resolve
			if $argument->$Safe::Isa::_isa (Test::YAFT::Argument::)
			;

		return [ map { $_->resolve } @$argument ]
			if Ref::Util::is_arrayref ($argument)
			&& $argument->[0]->$Safe::Isa::_isa (Test::YAFT::Argument::)
			;

		return $argument;
	}

	sub new {
		my ($class, @args) = @_;

		return bless {
			args     => { _parse_arguments @args },
			resolved => {},
		}, $class;
	}

	sub args {
		my ($self) = @_;

		return $self->{args};
	}

	sub resolve {
		my ($self, $name) = @_;

		$self->{resolved}{$name} = _resolve_assumption_argument $self->{args}{$name}
			unless exists $self->{resolved}{$name}
			;

		return $self->{resolved}{$name};
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Arguments - Parses and resolves assumption arguments

=head1 SYNOPSIS

	my $arguments = Test::YAFT::Arguments::->new (@args);

	my $value = $arguments->resolve (q (got));

=head1 METHODS

=head2 args

Returns hashref of parsed, unresolved arguments.

=head2 resolve

Resolves and caches value of a single named argument.

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut
