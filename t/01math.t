use Test::More qw(no_plan);

BEGIN {
    use_ok ('Date::Calendrical');
}

is(Date::Calendrical::floor(3.14159), 3, "Floor pi");

is(Date::Calendrical::floor(-3.14159), -4, "Floor -pi");

is(Date::Calendrical::round(3.14159), 3, "Round pi");

is(Date::Calendrical::round(-3.14159), -3, "Round pi");
