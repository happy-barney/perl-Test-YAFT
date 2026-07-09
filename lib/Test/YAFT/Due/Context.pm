package Test::YAFT::Due::Context {
    use v5.38;

    sub new ($class, $due) {
        return bless {
            due => $due,
        }, $class;
    }

    sub resolve ($self) {
        my $when_result = $self->_evaluate_when;

        return undef unless $when_result;
        return $self->{due}->message;
    }

    sub _evaluate_when ($self) {
        my $when = $self->{due}->when;
        return $when->();
    }
}

1;
