use Test::More qw(no_plan);

BEGIN {
    use_ok ('Date::Calendrical::Egyptian');
}

is(egyptian_epoch, -272787, 'Epoch');
is(fixed_from_egyptian(1, 1, 1), -272787, 'Fixed from Egyptian');

@e = egyptian_from_fixed(-272787);
is($e[0], 1, 'egyptian_from_fixed' );
is($e[1], 1, 'egyptian_from_fixed' );
is($e[2], 1, 'egyptian_from_fixed' );


