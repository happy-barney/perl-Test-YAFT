
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Cmp::Two_Arguments {
	use parent qw (Test::YAFT::Cmp::List_Arguments);

	use constant YAFT_PROTOTYPE => Test::YAFT::TWO_ARGUMENTS_PROTOTYPE;

	use mro;

	sub init {
		my ($self, $v1, $v2) = @_;

		$self->next::method ($v1, $v2);
	}

	sub expected_value_1 {
		$_[0]->{val}->[0];
	}

	sub expected_value_2 {
		$_[0]->{val}->[1];
	}

	sub expected_values {
		$_[0]->{val};
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Cmp::Two_Arguments - Base class for expectation with two arguments

=head1 SYNOPSIS

    declare_expectation some_expectation
        => isa => Test::YAFT::->EXPECTATION_WITH_TWO_ARGUMENTS
        ...
        ;

    # acts like
    sub some_expectation ($$);

=head1 METHODS

=head2 expected_value_1

Returns first expected value.

=head2 expected_value_2

Returns second expected value.

=head2 expected_values

Returns arrayref of expected values.

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

