
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Expect::Blessed {
	use parent qw (Test::YAFT::Expect Test::Deep::Blessed);

	sub descend {
		my ($self, $got) = @_;

		return $self->Test::Deep::Blessed::descend ($got);
	}

	sub render_stack {
		my ($self, $var) = @_;

		return qq ($var blessed to);
	}

	sub renderExp {
		my ($self) = @_;

		my $rendered = $self->_render_value ($self->_val);

		return $self->is_complement
			? qq (not $rendered)
			: $rendered
			;
	}

	sub renderGot {
		my ($self, $got) = @_;

		return $self->_render_value (blessed ($got));
	}

	1;
}
