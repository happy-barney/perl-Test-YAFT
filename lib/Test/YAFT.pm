
use v5.14;
use warnings;

use Syntax::Construct qw (package-block package-version);

package Test::YAFT {
	use parent qw (Exporter::Tiny);

	use Context::Singleton;
	use Ref::Util qw ();
	use Safe::Isa qw ();
	use Scalar::Util qw ();
	use Sub::Install qw ();
	use Sub::Override qw ();
	use Sub::Util qw ();

	use Test::Deep qw ();
	use Test::Differences qw ();
	use Test::More     v0.970 qw ();
	use Test::Warnings v0.038 qw (:no_end_test !done_testing);

	use Test::YAFT::Act;
	use Test::YAFT::Argument;
	use Test::YAFT::Argument::Arrange;
	use Test::YAFT::Argument::Got;
	use Test::YAFT::Argument::Skip_Reason;
	use Test::YAFT::Argument::Skip_When;
	use Test::YAFT::Argument::Throws;
	use Test::YAFT::Argument::Todo;
	use Test::YAFT::Attributes;
	use Test::YAFT::Cmp;
	use Test::YAFT::Cmp::Complement;
	use Test::YAFT::Dumper;

	use constant EXPECTATION_WITH_CODE_ARGUMENT   => q (Test::YAFT::Cmp::Code_Argument);
	use constant EXPECTATION_WITH_LIST_ARGUMENTS  => q (Test::YAFT::Cmp::List_Arguments);
	use constant EXPECTATION_WITH_NO_ARGUMENTS    => q (Test::YAFT::Cmp::No_Arguments);
	use constant EXPECTATION_WITH_SINGLE_ARGUMENT => q (Test::YAFT::Cmp::Single_Argument);
	use constant EXPECTATION_WITH_TWO_ARGUMENTS   => q (Test::YAFT::Cmp::Two_Arguments);

	use constant CODE_ARGUMENT_PROTOTYPE   => q (&);
	use constant NO_ARGUMENTS_PROTOTYPE    => q ();
	use constant NO_PROTOTYPE              => undef;
	use constant SINGLE_ARGUMENT_PROTOTYPE => q ($);
	use constant TWO_ARGUMENTS_PROTOTYPE   => q ($$);

	# v5.14 forward prototype declaration to prevent warnings from attributes
	sub act (&;@);
	sub arrange (&;@);
	sub arranged ($);
	sub BAIL_OUT ($);
	sub bail_out ($);
	sub done_testing (;$$);
	sub eq_deeply ($$);
	sub expect (&);
	sub expect_array_each ($);
	sub expect_array_length ($);
	sub expect_blessed ($);
	sub expect_blessed_ref ();
	sub expect_blessed_to ($);
	sub expect_bool ($);
	sub expect_code (&);
	sub expect_compare ($$);
	sub expect_complement ($);
	sub expect_data_contract ($);
	sub expect_data_contract_coerce ($);
	sub expect_defined ();
	sub expect_does ($);
	sub expect_ends_with ($);
	sub expect_exists ();
	sub expect_false ();
	sub expect_instance_of ($);
	sub expect_isa ($);
	sub expect_like ($);
	sub expect_number ($;$);
	sub expect_number_greater_than ($);
	sub expect_number_less_than ($);
	sub expect_obj_isa ($);
	sub expect_placeholder ($;$);
	sub expect_plain_ref ();
	sub expect_re ($);
	sub expect_ref_type ($);
	sub expect_starts_with ($);
	sub expect_str ($);
	sub expect_string ($);
	sub expect_undef ();
	sub expect_undefined ();
	sub expect_true ();
	sub got (&;@);
	sub had_no_warnings (;$);
	sub ignore ();
	sub not_important ();
	sub override (&);
	sub pass ($);
	sub plan ($;$);
	sub skip ($$);
	sub skip_reason (&);
	sub skip_when (&);
	sub throws (&);
	sub todo (&);
	sub todo_skip ($$);

	sub act (&;@)                       :Util;
	sub arrange (&;@)                   :Util(Test::YAFT::Argument::Arrange::);
	sub arranged ($)                    :Util;
	sub assume                          :Assumption(\&_test_yaft_assumption);
	sub BAIL_OUT ($)                    :Util(\&Test::More::BAIL_OUT);
	sub bail_out ($)                    :Util(\&Test::More::BAIL_OUT);
	sub cmp_details                     :Foundation(\&Test::Deep::cmp_details);
	sub deep_diag                       :Foundation(\&Test::Deep::deep_diag);
	sub diag                            :Util(\&Test::More::diag);
	sub declare_expectation             :Foundation;
	sub done_testing (;$$)              :Util;
	sub eq_deeply ($$)                  :Foundation(\&Test::Deep::eq_deeply);
	sub expect (&)                      :Util(Test::YAFT::Argument::Expect::);
	sub expect_all                      :Expectation(\&Test::Deep::all);
	sub expect_any                      :Expectation(\&Test::Deep::any);
	sub expect_array                    :Expectation(Test::YAFT::Cmp::Array);
	sub expect_array_each ($)           :Expectation(\&Test::Deep::array_each);
	sub expect_array_length ($)         :Expectation(\&Test::Deep::arraylength);
	sub expect_bag                      :Expectation(\&Test::Deep::bag);
	sub expect_blessed ($)              :Expectation(Test::YAFT::Expect::Blessed);
	sub expect_blessed_ref ()           :Expectation(Test::YAFT::Expect::Blessed_Ref);
	sub expect_blessed_to ($)           :Expectation(\&Test::Deep::blessed);
	sub expect_bool ($)                 :Expectation(\&Test::Deep::bool);
	sub expect_can                      :Expectation(Test::YAFT::Expect::Can);
	sub expect_code (&)                 :Expectation(Test::YAFT::Expect::Code);
	sub expect_compare ($$)             :Expectation(Test::YAFT::Cmp::Compare);
	sub expect_complement ($)           :Expectation(Test::YAFT::Expect::Complement);
	sub expect_data_contract ($)        :Expectation(Test::YAFT::Cmp::Data_Contract);
	sub expect_data_contract_coerce ($) :Expectation(Test::YAFT::Cmp::Data_Contract_Coerce);
	sub expect_defined ()               :Expectation(Test::YAFT::Cmp::Defined, 1);
	sub expect_does ($)                 :Expectation(Test::YAFT::Expect::Does);
	sub expect_ends_with ($)            :Expectation(Test::YAFT::Expect::Ends_With);
	sub expect_exists ()                :Expectation(Test::YAFT::Cmp::Exists);
	sub expect_false ()                 :Expectation(\&Test::Deep::bool, 0);
	sub expect_hash                     :Expectation(Test::YAFT::Cmp::Hash);
	sub expect_hash_each                :Expectation(Test::YAFT::Cmp::Hash_Each);
	sub expect_hash_keys                :Expectation(\&Test::Deep::hashkeys);
	sub expect_hash_keys_only           :Expectation(\&Test::Deep::hashkeysonly);
	sub expect_instance_of ($)          :Expectation(\&Test::Deep::obj_isa);
	sub expect_isa ($)                  :Expectation(\&Test::Deep::Isa);
	sub expect_like ($)                 :Expectation(\&Test::Deep::re);
	sub expect_listmethods              :Expectation(\&Test::Deep::listmethods);
	sub expect_method ($$)              :Expectation(\&Test::Deep::methods);
	sub expect_methods                  :Expectation(\&Test::Deep::methods);
	sub expect_none                     :Expectation(\&Test::Deep::none);
	sub expect_none_of                  :Expectation(\&Test::Deep::noneof);
	sub expect_num                      :Expectation(\&Test::Deep::num);
	sub expect_number ($;$)             :Expectation(\&Test::Deep::num);
	sub expect_number_greater_than ($)  :Expectation(Test::YAFT::Cmp::Compare,q (>));
	sub expect_number_less_than ($)     :Expectation(Test::YAFT::Cmp::Compare,q (<));
	sub expect_obj_isa ($)              :Expectation(\&Test::Deep::obj_isa);
	sub expect_placeholder ($;$)        :Expectation(Test::YAFT::Cmp::Placeholder);
	sub expect_plain_ref ()             :Expectation(Test::YAFT::Expect::Plain_Ref);
	sub expect_re ($)                   :Expectation(\&Test::Deep::re);
	sub expect_ref_type ($)             :Expectation(\&Test::Deep::reftype);
	sub expect_regexp_matches           :Expectation(\&Test::Deep::regexpmatches);
	sub expect_regexp_only              :Expectation(\&Test::Deep::regexponly);
	sub expect_regexpref                :Expectation(\&Test::Deep::regexpref);
	sub expect_regexpref_only           :Expectation(\&Test::Deep::regexprefonly);
	sub expect_scalarref                :Expectation(\&Test::Deep::scalref);
	sub expect_scalarref_only           :Expectation(\&Test::Deep::scalarrefonly);
	sub expect_set                      :Expectation(\&Test::Deep::set);
	sub expect_shallow                  :Expectation(\&Test::Deep::shallow);
	sub expect_starts_with ($)          :Expectation(Test::YAFT::Expect::Starts_With);
	sub expect_str ($)                  :Expectation(\&Test::Deep::str);
	sub expect_string ($)               :Expectation(\&Test::Deep::str);
	sub expect_subbag                   :Expectation(\&Test::Deep::subbagof);
	sub expect_subbag_of                :Expectation(\&Test::Deep::subbagof);
	sub expect_subhash                  :Expectation(\&_expect_hash,\&Test::Deep::subhashof);
	sub expect_subhash_of               :Expectation(\&_expect_hash,\&Test::Deep::subhashof);
	sub expect_subset                   :Expectation(\&Test::Deep::subsetof);
	sub expect_subset_of                :Expectation(\&Test::Deep::subsetof);
	sub expect_superbag                 :Expectation(\&Test::Deep::superbagof);
	sub expect_superbag_of              :Expectation(\&Test::Deep::superbagof);
	sub expect_superhash                :Expectation(\&_expect_hash,\&Test::Deep::superhashof);
	sub expect_superhash_of             :Expectation(\&_expect_hash,\&Test::Deep::superhashof);
	sub expect_superset                 :Expectation(\&Test::Deep::supersetof);
	sub expect_superset_of              :Expectation(\&Test::Deep::supersetof);
	sub expect_true ()                  :Expectation(\&Test::Deep::bool, 1);
	sub expect_undef ()                 :Expectation(Test::YAFT::Cmp::Defined, 0);
	sub expect_undefined ()             :Expectation(Test::YAFT::Cmp::Defined, 0);
	sub expect_value                    :Expectation(Test::YAFT::Cmp);
	sub explain                         :Util(\&Test::More::explain);
	sub fail                            :Assumption;
	sub due_message (&)                 :Util;
	sub due_reason                      :Util;
	sub due_to (&)                      :Util;
	sub due_when (&)                    :Util;
	sub got (&;@)                       :Util(Test::YAFT::Argument::Got::);
	sub had_no_warnings (;$)            :Assumption(\&Test::Warnings::had_no_warnings);
	sub ignore ()                       :Expectation(\&Test::Deep::ignore);
	sub it                              :Assumption(\&_test_yaft_assumption);
	sub nok                             :Assumption;
	sub not_important ()                :Expectation(\&Test::Deep::ignore);
	sub note                            :Util(\&Test::More::note);
	sub ok                              :Assumption;
	sub override (&)                    :Util(Test::YAFT::Argument::Override::);
	sub pass ($)                        :Assumption(\&Test::More::pass);
	sub plan ($;$)                      :Util;
	sub skip ($$)                       :Util;
	sub skip_reason (&)                 :Util(Test::YAFT::Argument::Skip_Reason::);
	sub skip_when (&)                   :Util(Test::YAFT::Argument::Skip_When::);
	sub subtest                         :Util;
	sub test_deep_cmp                   :Foundation(\&_create_expectation_class);
	sub test_yaft_cmp                   :Foundation(\&_create_expectation_class);
	sub test_frame (&)                  :Foundation;
	sub there                           :Assumption(\&_test_yaft_assumption);
	sub throws (&)                      :Util(Test::YAFT::Argument::Throws::);
	sub todo (&)                        :Util(Test::YAFT::Argument::Todo::);
	sub todo_skip ($$)                  :Util;

	my $SINGLETON_ACT = q (Test::YAFT::act);

	sub _build_got;
	sub _resolve_argument;
	sub _run_act;
	sub _run_coderef;
	sub _run_diag;
	sub _test_yaft_assumption_args;

	sub _build_expectation_array {
		my ($array) = @_;

		expect_use_class (
			+ expect_array_length (scalar @$array)
			+ Test::Deep::arrayelementsonly (@$array)
		);
	}

	sub _build_expectation_hash {
		expect_use_class (Test::Deep::hash (@_));
	}

	sub _build_got {
		my ($args) = @_;

		return _run_act
			unless exists $args->{got}
			;

		return _run_coderef ($args->{got}->{code})
			if $args->{got}->$Safe::Isa::_isa (Test::YAFT::Argument::Got::)
			;

		return _run_coderef ($args->{got})
			if Ref::Util::is_coderef ($args->{got})
			;

		return +{
			lives_ok => 1,
			value    => $args->{got},
			error    => undef,
		};
	}

	sub _build_todo {
		my ($args) = @_;

		return $args->{todo}->resolve
			if $args->{todo}->$Safe::Isa::_isa (Test::YAFT::Argument::Todo::)
			;

		return $args->{todo};
	}

	sub _create_expectation_class {
		my (%methods) = @_;

		state $serial = 0;
		my $prefix = q (Test::YAFT::Expect::__ANON__::);

		my $class = $prefix . ++$serial;
		my $isa = delete $methods{isa} // q (Test::YAFT::Cmp);

		if (exists $methods{prototype}) {
			my $prototype = delete $methods{prototype};
			$methods{YAFT_PROTOTYPE} = sub () { $prototype };
		}

		$methods{class} = sub { $class };

		{
			my @isa = Ref::Util::is_arrayref ($isa) ? @$isa : ($isa);
			eval qq (require $_) for @isa;

			no strict q (refs);
			@{ qq ($class\::ISA) } = @isa;
		}

		Sub::Install::install_sub ({as => $_, code => $methods{$_}, into => $class})
			for keys %methods
			;

		return $class;
	}

	sub _effective_caller {
		# TODO: explanation why -2?
		# TODO: integration tests
		# +1 for "myself"
		caller ($Test::Builder::Level - 2 + 1);
	}

	sub _expect_array {
		my ($builder, @data) = @_;

		$builder->(\ @data);
	}

	sub _expect_hash {
		my ($builder, @hash_data) = @_;

		my $hashref = @hash_data == 1
			? $hash_data[0]
			: { @hash_data }
			;

		$builder->($hashref);
	}

	sub _resolve_argument {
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

	sub _resolve_assumption_arguments {
		my ($args) = @_;

		_resolve_argument $args->{override};
		_resolve_argument $args->{arrange};
		_resolve_argument $args->{todo};
		_resolve_argument $args->{skip_reason};
		_resolve_argument $args->{skip_when};
	}

	sub _run_act {
		my $singleton = deduce ($SINGLETON_ACT)->context;

		my @missing = $singleton->unresolved;

		return {
			lives_ok => 0,
			value    => undef,
			error    => qq (Act dependencies not fulfilled: ${\ join q (, ), sort @missing }),
		} if @missing;

		_run_coderef ($singleton->act, $singleton->arguments);
	}

	sub _run_coderef {
		my ($builder, @args) = @_;

		my $result = { value => undef };
		$result->{lives_ok} = eval { $result->{value} = $builder->(@args); 1 };
		$result->{error} = $@;

		return $result;
	}

	sub _run_diag {
		my ($diag, $stack, $got) = @_;

		return
			unless $diag
			;

		return Test::More::diag ($diag->($stack, $got))
			if Ref::Util::is_coderef ($diag)
			;

		return Test::More::diag (@$diag)
			if Ref::Util::is_arrayref ($diag)
			;

		return Test::More::diag ($diag);
	}

	sub _test_yaft_assumption {
		my ($title, @args) = @_;

		my %args = _test_yaft_assumption_args (@args);

		my $guard = Sub::Override::->new (
			q (Data::Dumper::Dumper) => \ &Test::YAFT::Dumper::Dumper,
		);

		my ($caller) = caller;

		no strict q (refs);
		local ${qq (${caller}::TODO)} = exists $args{todo}
			? _build_todo (\ %args)
			: ${qq (${caller}::TODO)}
			;
		use strict q (refs);

		my $guard = Sub::Override::->new (
			q (Data::Dumper::Dumper) => \ &Test::YAFT::Dumper::Dumper,
		);

		my ($ok, $stack, $got, $expect);

		no strict q (refs);
		local *Test::Deep::hash = \& expect_hash;

		SKIP:
		test_frame {
			_resolve_assumption_arguments \ %args;

			my ($caller_package) = _effective_caller;

			no strict q (refs);

			my $todo = local ${qq (${caller_package}::TODO) } =
				Test::YAFT::Argument::Todo::->reason
				// ${qq (${caller_package}::TODO) }
				;

			use strict q (refs);

			if (Test::YAFT::Argument::Skip_When::->evaluate) {
				my $skip_reason = Test::YAFT::Argument::Skip_Reason::->reason // q ();
				$skip_reason = $skip_reason
					? qq ($skip_reason - $title)
					: $title
					;

				local $Test::Builder::Level = $Test::Builder::Level - 1;
				Test::More::->builder->skip ($skip_reason, $title);
				return 1;
			}

			my $result = _build_got (\ %args);

			my $expected_to_live = ! exists $args{throws};

			return fail $title, diag => $expected_to_live
				? qq (Expected to live but died: $result->{error})
				: q  (Expected to die but lives)
				if  $expected_to_live
				xor $result->{lives_ok}
				;

			($got, $expect) = $result->{lives_ok}
				? ($result->{value}, _resolve_argument $args{expect})
				: ($result->{error}, _resolve_argument $args{throws})
				;

			($ok, $stack) = Test::Deep::cmp_details ($got, $expect);

			return Test::More::ok ($ok, $title)
				if $ok
				|| defined $args{diag}
				|| $expect->$Safe::Isa::_isa (Test::Deep::Boolean::)
				;

			if ($expect->$Safe::Isa::_isa (Test::YAFT::Cmp::Complement::)) {
				Test::More::ok ($ok, $title);
				Test::More::diag (Test::Deep::deep_diag ($stack))
					unless $ok
					;
				return $ok;
			}

			# Deliberately print even when "TODO"
			Test::Differences::eq_or_diff $got, $expect, $title
				unless $ok
				;

			Test::More::diag (Test::Deep::deep_diag ($stack))
				if ref $got
				|| ref $expect
				;

			return;
		} or _run_diag ($args{diag}, $stack, $got);

		return $ok;
	}

	sub _test_yaft_assumption_args {
		my %args;

		while (@_) {
			my $key = shift;

			if (Scalar::Util::blessed ($key)) {
				$key->set_argument (\ %args), next
					if $key->isa (Test::YAFT::Argument::)
					;

				die qq (Ref ${\ ref $_[0] } not recognized);
			}

			my $value = shift;

			if (my ($property) = $key =~ m (^ with [_] (.*) $)x) {
				unshift @_, arrange { $property => $value };
				next;
			}

			# TODO: what should be good syntax here ?
			#push @{ $args{arrange} //= [] }, Test::YAFT::Arrange::->new (sub { $value }) and next
			#	if $key eq q (arrange);

			$args{$key} = $value;
		}

		return %args;
	}

	sub act (&;@) {
		my ($act, @dependencies) = @_;

		die q (Act already known in current context)
			if is_deduced $SINGLETON_ACT
			;

		proclaim $SINGLETON_ACT => Test::YAFT::Act::->new ($act, @dependencies);
	}

	sub arranged ($) {
		my ($name) = @_;

		return deduce $name
			if try_deduce $name
			;

		return undef;
	}

	sub done_testing (;$$) {
		shift
			if @_ > 1
			;

		goto &Test::More::done_testing;
	}

	sub due_message (&) {
		my ($message_code) = @_;

		return Test::YAFT::Due::->new (
			when    => sub { 1 },
			message => $message_code->(),
		);
	}

	sub due_when (&) {
		my ($when_code) = @_;

		return Test::YAFT::Due::->new (
			when    => $when_code,
			message => q (),
		);
	}

	sub due_reason (&) {
		my ($reason_code) = @_;
		my %reasons = $reason_code->();

		for my $name (keys %reasons) {
			Context::Singleton::proclaim (qq (Reason/$name) => $reasons{$name});
		}

		return values %reasons if wantarray;
		return (values %reasons)[0];
	}

	sub due_to (&) {
		my ($name_code) = @_;
		my $name = $name_code->();

		return Context::Singleton::deduce (qq (Reason/$name))
			if Context::Singleton::try_deduce (qq (Reason/$name))
			;

		die qq (Due reason '$name' not found);
	}

	sub expectation {
		my ($name, %config) = @_;

		$config{yaft_dump_builder} //= sub { $name };

		my $caller    = caller;
		my $class     = test_deep_cmp (%config);
		my $code      = sub { $class->new (@_) };
		my $prototype = ($class->can (q (YAFT_PROTOTYPE)) // sub {})->();

		$code = Sub::Util::set_prototype ($prototype => $code)
			if defined $prototype
			;

		Sub::Install::install_sub ({
			as   => $name,
			into => $caller,
            code => $code,
		});

		return $name;
	}

	sub done_testing (;$$) {
		shift
			if @_ > 1
			;

		goto &Test::More::done_testing;
	}

	sub fail {
		my ($title, @args) = @_;

		test_frame {
			_test_yaft_assumption $title,
				diag => q (),
				@args,
				got => 0,
				expect => expect_true,
				;
		}
	}

	sub nok {
		my ($message, %args) = @_;

		test_frame {
			_test_yaft_assumption $message,
				%args,
				expect => expect_false,
				diag   => q (),
				;
		}
	}

	sub ok {
		my ($message, %args) = @_;

		test_frame {
			_test_yaft_assumption $message,
				%args,
				expect => expect_true,
				diag   => q (),
				;
		}
	}

	sub plan ($;$) {
		unshift @_, q (tests)
			if @_ == 1
			;

		goto \& Test::More::plan;
	}

	sub skip ($$) {
		my ($how_many, $reason) = @_;

		@_ = ($reason, $how_many);

		goto \& Test::More::skip;
	}

	sub subtest {
		my ($title, $code) = @_;

		test_frame {
			Test::More::subtest $title, $code;
		};
	}

	sub test_frame (&) {
		my ($code) = @_;

		# 1 - caller sub context
		# 2 - this sub context
		# 3 - frame
		# 4 - code arg context
		local $Test::Builder::Level = $Test::Builder::Level + 4;

		&frame ($code);
	}

	sub todo_skip ($$) {
		my ($how_many, $reason) = @_;

		@_ = ($reason, $how_many);

		goto \& Test::More::todo_skip;
	}

	1;
};
