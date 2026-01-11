
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT::Dumper {
	use parent q (Data::Dumper);

	use Ref::Util;
	use Scalar::Util;
	use Test::Deep;
	use Test::Deep::Hash;

	use mro;

	my %builder_map;
	my %ref_map;
	my %class_dumper_map;

	__PACKAGE__->register_class_dumper (Test::Deep::All:: => (
		builder => q (expect_all),
		args    => \& test_yaft_list_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Any:: => (
		builder => q (expect_any),
		args    => \& test_yaft_list_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Array:: => (
		builder => q (expect_array),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ArrayEach:: => (
		builder => q (expect_array_each),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ArrayElementsOnly:: => (
		builder => q (expect_array_elements_only),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ArrayLength:: => (
		builder => q (expect_array_length),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ArrayLengthOnly:: => (
		builder => q (expect_array_length_only),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Blessed:: => (
		builder => q (expect_blessed),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Boolean:: => (
		builder => q (expect_bool),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Code:: => (
		builder => q (expect_code),
		args    => \& test_yaft_single_argument
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Class:: => (
		builder => \& _test_deep_class_builder,
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Hash:: => (
		builder => q (expect_hash),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::HashEach:: => (
		builder => q (expect_hash_each),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::HashKeys:: => (
		builder => q (expect_hash_keys),
		args    => \& _test_deep_hash_keys_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::HashKeysOnly:: => (
		builder => q (expect_hash_keys_only),
		args    => \& _test_deep_hash_keys_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Ignore:: => (
		builder => q (ignore),
		args    => \& test_yaft_no_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Isa:: => (
		builder => q (expect_isa),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ListMethods:: => (
		builder => q (expect_listmethods),
		args    => \& _test_deep_methods_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Methods:: => (
		builder => q (expect_methods),
		args    => \& _test_deep_methods_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::None:: => (
		builder => q (expect_none),
		args    => \& test_yaft_list_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Number:: => (
		builder => q (expect_num),
		args    => \& _test_deep_number_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Obj:: => (
		builder => q (expect_obj_isa),
		args    => \& test_yaft_single_argument
	));

	__PACKAGE__->register_class_dumper (Test::Deep::RefType:: => (
		builder => q (expect_ref_type),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Regexp:: => (
		builder => q (expect_re),
		args    => \& _test_deep_regexp_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::RegexpMatches:: => (
		builder => q (expect_regexp_matches),
		args    => \& _test_deep_regexp_matches_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::RegexpOnly:: => (
		builder => q (expect_regexp_only),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::RegexpRef:: => (
		builder => q (expect_regexpref),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::RegexpRefOnly:: => (
		builder => q (expect_regexpref_only),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ScalarRef:: => (
		builder => q (expect_scalarref),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::ScalarRefOnly:: => (
		builder => q (expect_scalarref_only),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Set:: => (
		builder => \& _test_deep_set_builder,
		args    => \& test_yaft_list_arguments,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Shallow:: => (
		builder => q (expect_shallow),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::String:: => (
		builder => q (expect_str),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::SubHash:: => (
		builder => q (expect_subhash),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::SuperHash:: => (
		builder => q (expect_superhash),
		args    => \& test_yaft_single_argument,
	));

	__PACKAGE__->register_class_dumper (Test::Deep::Shallow:: => (
		builder => q (expect_shallow),
		args    => \& test_yaft_single_argument
	));

	__PACKAGE__->register_class_dumper (Test::Deep::String:: => (
		builder => q (expect_str),
		args    => \& test_yaft_single_argument
	));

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

			return _dump_type_tiny => ()
				if $value->$Safe::Isa::_isa (q (Type::Tiny))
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

	sub _dump_type_tiny {
		my ($self, $value, $name) = @_;

		return $value->display_name;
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

	sub _test_deep_hash_keys_arguments {
		my ($dumper, $value) = @_;

		return sort keys %{ $value->{val} };
	}

	sub _test_deep_methods_arguments {
		my ($dumper, $value) = @_;

		return map {
			my ($name, $arguments) = @$_;

			+( @$name == 1 ? @$name : $name, $arguments)
		} @{ $value->{methods} };
	}

	sub _test_deep_number_arguments {
		my ($dumper, $value) = @_;

		return grep { defined } $value->{val}, $value->{tolerance};
	}

	sub _test_deep_regexp_arguments {
		my ($dumper, $value) = @_;

		my @arguments = ($value->{val});

		push @arguments, (_test_deep_regexp_matches_arguments ($dumper, $value->{matches}{val}))[0]
			if $value->{matches}
			;

		push @arguments, $value->{flags}
			if $value->{flags}
			;

		return @arguments;
	}

	sub _test_deep_regexp_matches_arguments {
		my ($dumper, $value) = @_;

		return (
			$value->{val}->$Safe::Isa::_isa (Test::Deep::Array::)
				? $value->{val}{val}
				: $value->{val}
				,
			$value->{regex},
		);
	}

	sub _test_deep_class_builder {
		my ($value, $args) = @_;

		my $builder = $value->{snobby}
			? q (expect_use_class)
			: q (expect_no_class)
			;

		return +($builder, $args);
	}

	sub _test_deep_set_builder {
		my ($value, $args) = @_;

		return +(expect_none_of => $args)
			if $value->{SubSup} eq q (none)
			;

		my $expectation = q (expect_);

		$expectation .= $value->{SubSup};
		$expectation .= q (er)
			if $value->{SubSup} eq q (sup)
			;

		$expectation .= $value->{IgnoreDupes}
			? q (set)
			: q (bag)
			;

		return +($expectation => $args);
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

	__PACKAGE__->register_class_dumper (q (Test::Deep::Blessed) => (
		builder => q (expect_blessed),
		args    => \& test_yaft_single_argument
	));

	1;
};
