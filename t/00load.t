# t/01_ini.t; just to load Date::Calendrical by using it

use Test::More qw(no_plan);

BEGIN {
    use_ok ('Date::Calendrical');
}

