
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Cmp::Code_Argument {
	use parent qw (Test::YAFT::Cmp::Single_Argument);

	use constant YAFT_PROTOTYPE => Test::YAFT::CODE_ARGUMENT_PROTOTYPE;

	sub expected_code {
		return $_[0]->expected_value;
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Cmp::Code_Argument - Base class for expectation with coderef argument

=head1 SYNOPSIS

    declare_expectation some_expectation
        => isa => Test::YAFT::->EXPECTATION_WITH_CODE_ARGUMENT
        ...
        ;

    # acts like
    sub some_expectation (&);

=head1 METHODS

=head2 expected_code

Returns provided coderef.

=head2 expected_values

Returns arrayref with provided coderef.

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

