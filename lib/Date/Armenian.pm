# $Header: /cvsroot/date-calendrical/lib/Date/Armenian.pm,v 1.6 2002/09/05 02:14:24 rbowen Exp $
package Date::Armenian;
use strict;

use vars qw($VERSION @ISA @EXPORT);
use Date::Calendrical;
use Date::Egyptian;
$VERSION = (qw'$Revision: 1.6 $')[1];
@ISA = qw(Exporter);
@EXPORT = qw(armenian_epoch fixed_from_armenian armenian_from_fixed);

# Documentation {{{

=head1 NAME

Date::Armenian - Implements Armenian calendrical
conversions

=head1 VERSION

$Revision: 1.6 $

=head1 SYNOPSIS

    use Date::Armenian;
    $epoch = armenian_epoch();

    ($year, $month, $day)  = armenian_from_fixed($date);

=head1 DESCRIPTION

Implements the ancient Armenian calendar, as discussed on Page 25 and
following.

=cut

# }}}

# sub armenian_epoch {{{

=head2 armenian_epoch

  $epoch = armenian_epoch();

Returns ancient armenian epoch.

Formula 1.29, Page 25.

=cut

sub armenian_epoch { 201443 }
#}}}

# fixed_from_armenian {{{

=head2 fixed_from_armenian

   $fixed = fixed_from_armenian( $year, $month, $day );

Returns fixed date, given armenian date.

Formula 1.30, Page 25.

=cut

sub fixed_from_armenian {
    my ($year, $month, $day) = @_;

    return armenian_epoch() +
           fixed_from_egyptian(
                        $year, $month, $day) -
           egyptian_epoch();
} # }}}

# armenian_from_fixed {{{

=head2 armenian_from_fixed

   ($year, $month, $day) = armenian_from_fixed($date);

Returns an armenian date, given a RD.

Formula 1.31, Page 25.

=cut

sub armenian_from_fixed {
    my $date = shift;

    return egyptian_from_fixed( 
            $date + 
            egyptian_epoch() 
            - armenian_epoch() );
} # }}}

# Armenian months {{{

=head2 month

  $month = Date::Armenian::month(3);

Returns the month name for the given armenian month, in the range 1..12

Month names listed on page 26.

=cut

sub month {
    my $month = shift;
    my @months = qw(Nawasardi Hori Sahmi Tre Kaloch Arach Mehekani Areg
    Ahekani Mareri Margach Hrotich);
    return $months[ $month - 1 ];
} # }}}

1;

