
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Cmp::Single_Argument {
	use parent qw (Test::YAFT::Cmp);

	use constant YAFT_PROTOTYPE => Test::YAFT::SINGLE_ARGUMENT_PROTOTYPE;

	sub expected_value {
		$_[0]->{val};
	}

	sub expected_values {
		[ $_[0]->{val} ];
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Cmp::Single_Argument - Base class for expectation with single argument

=head1 SYNOPSIS

    declare_expectation some_expectation
        => isa => Test::YAFT::->EXPECTATION_WITH_SINGLE_ARGUMENT
        ...
        ;

    # acts like
    sub some_expectation ($);

=head1 METHODS

=head2 expected_value

Returns expected value.

=head2 expected_values

Returns arrayref of expected values.

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

