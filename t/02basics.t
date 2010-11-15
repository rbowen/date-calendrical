use Test::More qw(no_plan);

BEGIN {
    use_ok ('Date::Calendrical');
}

is(time_from_moment(0.8), '19:12:00', 'time_from_moment');

is(jd_epoch, -1721424.5, 'Julian Epoch');
is(moment_from_jd(0), -1721424.5, 'moment_from_jd');

is(fixed_from_jd(0), -1721425, 'fixed_from_jd');

is(moment_from_jd(0), -1721424.5, 'moment_from_jd');

is(jd_from_moment(-1721424.5),0, 'jd_from_moment');

