# $Header: /cvsroot/date-calendrical/lib/Date/Egyptian.pm,v 1.5 2002/09/05 02:14:24 rbowen Exp $
package Date::Egyptian;
use strict;

use Exporter ();
use vars qw($VERSION @ISA @EXPORT);
use Date::Calendrical;
$VERSION = (qw'$Revision: 1.5 $')[1];
@ISA = qw(Exporter);
@EXPORT = qw(egyptian_epoch fixed_from_egyptian egyptian_from_fixed);

# Documentation {{{

=head1 NAME

Date::Egyptian - Implements Egyptian calendrical
conversions

=head1 VERSION

$Revision: 1.5 $

=head1 SYNOPSIS

    use Date::Egyptian;
    $epoch = egyptian_epoch();

    $egypt = egyptian_from_fixed($date);

=head1 DESCRIPTION

Implements the ancient Egyptian calendar, as discussed on Page 24 and
following.

=cut

# }}}

# sub egyptian_epoch {{{

=head2 egyptian_epoch

  $epoch = egyptian_epoch();

Returns ancient egyptian epoch.

Formula 1.26, Page 24.

=cut

sub egyptian_epoch { fixed_from_jd(1448638) }
#}}}

# fixed_from_egyptian {{{

=head2 fixed_from_egyptian

   $fixed = fixed_from_egyptian( $year, $month, $day );

Returns fixed date, given egyptian date.

Formula 1.27, Page 25.

=cut

sub fixed_from_egyptian {
    my ($year, $month, $day) = @_;
    return egyptian_epoch() +
           ( 365 * ($year - 1))
           + (30 * ($month - 1))
           + ( $day - 1);
} # }}}

# egyptian_from_fixed {{{

=head2 egyptian_from_fixed

   ($year, $month, $day) = egyptian_from_fixed($date);

Returns an egyptian date, given a RD.

Formula 1.28, Page 25.

=cut

sub egyptian_from_fixed {
    my $date = shift;
    my $days = $date - egyptian_epoch();
    my $year = floor($days/365) + 1;
    my $month = floor( ($days % 365)/30 ) + 1;
    my $day = $days - ( 365 * ( $year -1 )) - ( 30 * ($month - 1) ) + 1;
    return( $year, $month, $day );
} # }}}

1;

