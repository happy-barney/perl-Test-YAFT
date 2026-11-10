
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Cmp::No_Arguments {
	use parent qw (Test::YAFT::Cmp);

	use constant YAFT_PROTOTYPE => Test::YAFT::NO_ARGUMENTS_PROTOTYPE;

	sub init {
	}

	sub yaft_dump_args {
		\ &Test::YAFT::Dumper::test_yaft_no_arguments
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Cmp::No_Arguments - Base class for expectation without argument

=head1 SYNOPSIS

    declare_expectation some_expectation
        => isa => Test::YAFT::->EXPECTATION_WITH_NO_ARGUMENTS
        ...
        ;

    # acts like
    sub some_expectation ();

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

