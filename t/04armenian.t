
use Test::More qw(no_plan);

BEGIN {
    use_ok ('Date::Calendrical::Egyptian');
    use_ok ('Date::Calendrical::Armenian');
}

is( Date::Calendrical::Armenian::month(1), 'Nawasardi', 'Month 1');
is( Date::Calendrical::Armenian::month(2), 'Hori', 'Month 2');
is( Date::Calendrical::Armenian::month(3), 'Sahmi', 'Month 3');
is( Date::Calendrical::Armenian::month(4), 'Tre', 'Month 4');
is( Date::Calendrical::Armenian::month(5), 'Kaloch', 'Month 5');
is( Date::Calendrical::Armenian::month(6), 'Arach', 'Month 6');
is( Date::Calendrical::Armenian::month(7), 'Mehekani', 'Month 7');
is( Date::Calendrical::Armenian::month(8), 'Areg', 'Month 8');
is( Date::Calendrical::Armenian::month(9), 'Ahekani', 'Month 9');
is( Date::Calendrical::Armenian::month(10), 'Mareri', 'Month 10');
is( Date::Calendrical::Armenian::month(11), 'Margach', 'Month 11');
is( Date::Calendrical::Armenian::month(12), 'Hrotich', 'Month 12');

is( armenian_epoch(0), 201443, 'Epoch');

is( armenian_from_fixed(201443), (1, 1, 1), 'Armenian from fixed');
is( fixed_from_armenian(1, 1, 1), 201443, 'Fixed from Armenian');

