package Test::YAFT::Due {
    use v5.38;
    use overload
        q (|)   => \ &_op_or,
        q (&)   => \ &_op_and,
        q ("")  => \ &_stringify,
        ;

    sub new {
        my ($class, %args) = @_;
        return bless {
            when    => $args{when}    // sub { 1 },
            message => $args{message} // q (),
        }, $class;
    }

    sub when ($self) {
        return $self->{when};
    }

    sub message ($self) {
        return $self->{message};
    }

    sub with_when ($self, $when) {
        return ref ($self)->new (
            when    => $when,
            message => $self->message,
        );
    }

    sub with_message ($self, $message) {
        return ref ($self)->new (
            when    => $self->when,
            message => $message,
        );
    }

    sub due_message ($self, $message_code) {
        return $self->with_message ($message_code->());
    }

    sub due_when ($self, $when_code) {
        return $self->with_when ($when_code);
    }

    sub context ($self) {
        return Test::YAFT::Due::Context::->new ($self);
    }

    sub _op_or ($left, $right, $swapped = undef) {
        return Test::YAFT::Due::Or::->new ($left, $right);
    }

    sub _op_and ($left, $right, $swapped = undef) {
        return Test::YAFT::Due::And::->new ($left, $right);
    }

    sub _stringify ($self, $other = undef, $swapped = undef) {
        return sprintf q (Due[when=%s, message=%s]),
            $self->when,
            $self->message // q (undef)
            ;
    }
}

package Test::YAFT::Due::Or {
    use v5.38;
    use parent -norequire, q (Test::YAFT::Due);

    sub new ($class, $left, $right) {
        return bless {
            left  => $left,
            right => $right,
        }, $class;
    }

    sub when ($self) {
        my $left_context  = $self->{left}->context;
        my $right_context = $self->{right}->context;

        return sub {
            return $left_context->resolve // $right_context->resolve;
        };
    }

    sub message ($self) {
        return q ();
    }
}

package Test::YAFT::Due::And {
    use v5.38;
    use parent -norequire, q (Test::YAFT::Due);

    sub new ($class, $left, $right) {
        return bless {
            left  => $left,
            right => $right,
        }, $class;
    }

    sub when ($self) {
        my $left_context  = $self->{left}->context;
        my $right_context = $self->{right}->context;

        return sub {
            my $left_result  = $left_context->resolve;
            my $right_result = $right_context->resolve;

            return undef unless defined $left_result && defined $right_result;
            return $left_result . q ( ) . $right_result;
        };
    }

    sub message ($self) {
        return q ();
    }
}

1;
