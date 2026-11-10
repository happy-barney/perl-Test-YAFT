
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Cmp::List_Arguments {
	use parent qw (Test::YAFT::Cmp);

	use constant YAFT_PROTOTYPE => Test::YAFT::NO_PROTOTYPE;

	use mro;

	sub init {
		my ($self, @list) = @_;

		$self->next::method (\ @list);
	}

	sub expected_values {
		$_[0]->{val};
	}

	sub yaft_dump_args {
		\ &Test::YAFT::Dumper::test_yaft_list_arguments
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

Test::YAFT::Cmp::List_Arguments - Base class for expectation with list of arguments

=head1 SYNOPSIS

    declare_expectation some_expectation
        => isa => Test::YAFT::->EXPECTATION_WITH_LIST_ARGUMENTS
        ...
        ;

    # acts like
    sub some_expectation;

=head1 METHODS

=head2 expected_values

Returns arrayref of expected values.

=head1 AUTHOR

Branislav Zahradník <barney.cpan@gmail.com>

=head1 COPYRIGHT AND LICENCE

This module is part of L<Test::YAFT> distribution.

=cut

