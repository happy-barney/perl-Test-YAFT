
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Dumper {
	use parent q (Data::Dumper);

	use Ref::Util;
	use Scalar::Util;

	use mro;

	my %builder_map;
	my %ref_map;
	my %class_dumper_map;

	sub new {
		my ($class, @args) = @_;

		my $self = $class->next::method (@args);

		$self->{useperl} = 1;

		return $self;
	}

	sub _detect_dump_method {
		my ($self, $value, $name) = @_;

		if (my $class = Scalar::Util::blessed ($value)) {

			my $refaddr = Scalar::Util::refaddr ($value);

			return _dump_builder => $builder_map{$refaddr}
				if $ref_map{$refaddr}
				;

			return _dump_yaft => ()
				if $class->can (q (yaft_dump))
				;

			return _dump_class => $class_dumper_map{$class}
				if exists $class_dumper_map{$class}
				;
		}

		return _dump_value => ();
	}

	sub _dump {
		my ($self, $value, $name) = @_;

		my ($method, @args) = $self->_detect_dump_method ($value, $name);

		return $self->$method ($value, $name, @args);
	}

	sub _dump_builder {
		my ($self, $value, $name, $data) = @_;

		my $builder = $data->{builder};
		my $args    = $data->{args} // [];
		my $indent  = $self->_indent;

		return qq ($builder ())
			unless @$args
			;

		$self->{level} ++;

		my @args = map { $self->_indent . $self->_dump ($_, q ()) . q (,) } @$args;

		$self->{level} --;

		return join qq (\n) => (
			qq [$builder (],
			@args,
			qq [$indent)]
		);
	}

	sub _dump_class {
		my ($self, $value, $name, $data) = @_;

		my $builder = $data->{builder};
		my $args    = $data->{args};

		($builder, $args) = $builder->($value, $args)
			if Ref::Util::is_plain_coderef ($builder)
			;

		$args = $self->can ($args)
			unless Ref::Util::is_plain_coderef ($args)
			;

		return $self->_dump_builder ( $value, $name, {
			builder => $builder,
			args    => [ $args->($self, $value) ],
		});
	}

	sub _dump_value {
		my ($self, $value, $name) = @_;

		my $result = $self->SUPER::_dump ($value, $name);

		return $self->_format_dump_result ($result);
	}

	sub _dump_yaft {
		my ($self, $value, $name) = @_;

		return $value->yaft_dump ($self, $name);
	}

	sub _format_dump_result {
		my ($self, $result) = @_;

		# qr/(?^u:foo)/ => qr/foo/u
		$result =~ s ( ^ ( qr/) [(] [?] [\^] ([a-z]+) [:] (.*) [)] (/) ) ($1$3$4$2)x
			if $] < 5.020
			;

		return $result;
	}

	sub _indent {
		my ($self) = @_;

		return $self->{xpad} x $self->{level};
	}

	sub Dumper {
		__PACKAGE__->Dump ([@_]);
	}

	sub register_ref_builder {
		my ($class, $ref, $builder, @args) = @_;

		return
			unless my $refaddr = Scalar::Util::refaddr ($ref)
			;

		$builder_map{$refaddr} = {
			builder => $builder,
			args    => \ @args,
		};

		# Use weaken mechanism to track `$ref`'s life time
		$ref_map{$refaddr} = $ref;
		Scalar::Util::weaken ($ref);

		();
	}

	sub register_class_dumper {
		my ($self, $class, %args) = @_;

		$class_dumper_map{$class} = {
			builder => $args{builder} // qq (new ${class}::),
			args    => $args{args}    // \& test_yaft_single_argument,
		};

		();
	}

	sub test_yaft_list_arguments {
		my ($dumper, $value) = @_;

		return @{ $value->{val} };
	}

	sub test_yaft_no_arguments {
	}

	sub test_yaft_single_argument {
		my ($dumper, $value) = @_;

		return $value->{val};
	}

	1;
};
