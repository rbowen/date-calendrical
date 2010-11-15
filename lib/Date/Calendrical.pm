#$Header: /cvsroot/date-calendrical/lib/Date/Calendrical.pm,v 1.8 2002/09/05 02:13:48 rbowen Exp $
package Date::Calendrical;
use strict;

use Exporter;
use vars qw($VERSION @ISA @EXPORT);
$VERSION     = (qw'$Revision: 1.8 $')[1];
@ISA         = qw(Exporter);

# Note that we are exporting EVERYTHING. This will almost certainly
# change in later releases.
@EXPORT      = qw(jd_epoch moment_from_jd fixed_from_jd
                jd_from_moment jd_from_fixed mjd_epoch fixed_from_mjd
                mjd_from_fixed time_from_moment floor round amod
                day_of_week_from_fixed kday_on_or_before
                );

# Documentation {{{

=head1 NAME

Date::Calendrical - Functions from Calendrical Calculations

=head1 VERSION

$Revision: 1.8 $

=head1 SYNOPSIS

  use Date::Calendrical;
  use Date::Calendrical qw(Armenian Egyptian Mayan);

=head1 DESCRIPTION

This module contains the functions described in Calendrical
Calculations, The Millenium Edition, by Reingold and Dershowitz. It is,
I believe, with their blessing that I do this, although I never received
confirmation back as to whether putting it on CPAN is something that
they would condone. They did mention that they would want to distribute
it with their book once it was complete, as though that would be a
detriment! :-)

Yes, I am aware of Date::Convert, and that it is a similar beast. There
are two reasons why I am doing this anyway.

First, and most importantly, I am not doing this in order to solve a
particular problem, or for a particular project, but because it
interests me, and, as such, it is more interesting to do it myself than
to use a module that someone else has already written.

Secondly, Morty's work is based off of the original Calendrical
Calculations, and the new edition has a number of improvements and
fixes, and so is more accurate.

Anyways, this will not be ready for a while, and Morty has done good
work. You should look at his stuff first.

Formula numbers and page numbers are from Calendrical Calculations, the
Millenium Edition, paperback (ISBN 0 521 77752 6).

Please note that I have taken the convention of changing dashes (-) to
underscores (_) in the names of functions. Thus, fixed-from-roman
(Formula 3.10, Page 67) becomes sub fixed_from_roman. This is personal
bias, and has no more significance than that. If the authors of the book
object, I'll change this.

=head1 AUTHOR

	Rich Bowen
	CPAN ID: RBOW
	rbowen@rcbowen.com
	http://www.rcbowen.com

=head1 COPYRIGHT

Copyright (c) 2001 Rich Bowen. All rights reserved.
This program is free software; you can redistribute
it and/or modify it under the same terms as Perl itself.

Calendrical Calculations is (c) 2001 Edward M. Reingold and Nachum
Dershowitz, and was published by Cambridge University Press. You really
should buy a copy. This code can only be considered an appendix to that
work.

The full text of the license can be found in the
LICENSE file included with this module.

=head1 SEE ALSO

perl(1).

Reefknot - http://www.reefknot.org/

http://dates.rcbowen.com/

datetime@perl.org

=head1 PUBLIC METHODS

Note that ALL of these functions are exported in this version. This will
almost certainly change in future versions, and is just for my
convenience during development. Heck, the whole package is for my
convenience, so you should expect API to change based on my whims. If
you are using this for real projects, you really need to tell me about
it, and I'll start being more careful.

=cut

#}}}

# sub import {{{

sub import {
    my $self = shift;
    my @modules = @_;
    my $package = (caller())[0];

    my @failed;
    foreach my $module (@modules) {
        my $code = "package $package; use Date::Calendrical::$module;";
        eval($code);
        if($@) {
            warn $@;
            push (@failed, $module);
        }
    }

    @failed and die "Could not import qw(" . join(' ', @failed) . ")";

# Export methods
    {
    no strict 'refs';
    foreach my $sym (@EXPORT) {
        *{"${package}::$sym"} = \&{$sym};
    }
    }
} #}}}

# sub jd_epoch {{{

=head2 jd_epoch

    $jd_epoch = jd_epoch();

Returns the date of the start of the julian day epoch, relative to R.D.
(Rata Die - fixed date) used throughout all calculations.

Formula 1.2, Page 19

=cut

sub jd_epoch { -1721424.5 }

#}}}

# sub moment_from_jd {{{

=head2 moment_from_jd

    $t = moment_from_jd($jd);

Returns the "moment", given the JD date.

Formula 1.3, Page 19.

=cut

sub moment_from_jd {
    my $jd = shift;
    return $jd + jd_epoch;
} #}}}

# sub fixed_from_jd {{{

=head2 fixed_from_jd

    $date = fixed_from_jd($jd);

Returns the RD, given the JD date.

Formula 1.8, Page 20

=cut

sub fixed_from_jd {
    my $jd = shift;
    return floor( moment_from_jd($jd) );
} #}}}

# sub jd_from_moment {{{

=head2 jd_from_moment

    $jd = jd_from_moment($t);

Returns the JD, given the RD "moment".

Formula 1.4, Page 19.

=cut

sub jd_from_moment {
    my $t = shift;
    return $t - jd_epoch;
} #}}}

# sub jd_from_fixed {{{

=head2 jd_from_fixed

    $jd = jd_from_fixed($date);

Returns the JD, given a fixed date.

Formula 1.9, Page 20.

=cut

sub jd_from_fixed {
    my $date = shift;
    return jd_from_moment($date);
} # }}}

# sub mjd_epoch {{{

=head2 mjd_epoch

    $mjd_epoch = mjd_epoch();

Returns the epoch of the modified julian date

Forumla 1.5, Page 19.

=cut

sub mjd_epoch { 678576 }

#}}}

# sub fixed_from_mjd {{{

=head2 fixed_from_mjd

    $date = fixed_from_mjd($mjd);

Returns the MJD given a fixed date.

Forumla 1.6, Page 19.

=cut

sub fixed_from_mjd {
    my $mjd = shift;
    return $mjd + mjd_epoch;
} #}}}

# sub mjd_from_fixed {{{

=head2 mjd_from_fixed

    $mjd = mjd_from_fixed($date);

Returns the MJD, given a fixed (RD) date.

Formula 1.7, Page 19.

=cut

sub mjd_from_fixed {
    my $date = shift;
    return $date - mjd_epoch;
} #}}}

# sub time_from_moment {{{

=head2 time_from_moment

    $time = time_from_moment($t);

Returns a time string of the format hour:minute:second, given a RD
moment.

Forumla 1.24, Page 24.

=cut

sub time_from_moment {
    my $t = shift;

    my $hour = floor( ($t * 24) % 24 );
    $hour = sprintf('%02d', $hour);

    my $minute = floor( ($t * 24 * 60) % 60 );
    $minute = sprintf('%02d', $minute);

    my $second = round( ($t * 24 * 60 * 60) % 60 );
    $second = sprintf('%02d', $second);

    return "$hour:$minute:$second";
} #}}}

# Supporting mathematical functions {{{

=head1 Supporting mathematical functions

The following are mathematical functions, not directly date related, but
used throughout, and not Perl builtins.

=head2 floor

    $f = floor($x);

The mathematical "floor" function, defined as the largest integer less
than or equal to x. For example, floor(pi) is 3, and floor(-pi) is -4.

Introduced page 19. Not given a formula number, as it is a fundamental
mathematical concept.

=cut

sub floor {
    my $x = shift;
    if ($x >= 0) {
        return int($x);
    } else {
        return int($x-1);
    }
}

=head2 round

    $x = round($x);

Rounds to nearest integer.

Formula 1.10, Page 20.

=cut

sub round { return floor($_[0] + 0.5) }

=head2 amod

$amod = amod( $x, $y ); # Returns $x amod $y

x amod y is defined to be y, if x mod y is 0, and x mod y otherwise.
This is called the I<adjusted remainder function>

=cut

sub amod {
    my ($x, $y) = @_;
    my $a = $x % $y;
    return $a ? $a : $y;
}

#}}}

# Days {{{

=head2 Days of the week (sunday, monday, etc)

Formulae 1.32 - 1.38, Page 27

=cut

sub sunday    {0}
sub monday    {1}
sub tuesday   {2}
sub wednesday {3}
sub thursday  {4}
sub friday    {5}
sub saturday  {6}
#}}}

# sub day_of_week_from_fixed {{{

=head2 day_of_week_from_fixed

    $dow = day_of_week_from_fixed( $rd );

Returns the day of the week, given a RD date.

Formula 1.39, Page 27

=cut

sub day_of_week_from_fixed { return $_[0] % 7 }
#}}}

# sub kday_on_or_before {{{

=head2 kday_on_or_before

    $rd = kday_on_or_before( $date, $k );

Given a date, and a k, finds the kth day of the week (k=0 for Sunday,
and so on) that falls on or before the specified date.

Formula 1.40, 1.41, Page 27

=cut

sub kday_on_or_before {
    my ($date, $k) = @_;
    return $date - day_of_week_from_fixed( $date - $k );
} # }}}

# sub kday_on_or_after {{{

=head2 kday_on_or_after

    $rd = kday_on_or_after( $date, $k );

Given a date, and a k, finds the kth day of the week (k=0 for Sunday,
and so on) that falls on or after the specified date.

Formula 1.46, Page 29

=cut

sub kday_on_or_after {
    my ($date, $k) = @_;
    return kday_on_or_before( $date + 6, $k );
} # }}}

# sub kday_nearest {{{

=head2 kday_nearest

    $rd = kday_nearest( $date, $k );

Given a date, and a k, finds the kth day of the week (k=0 for Sunday,
and so on) that falls nearest the specified date.

Formula 1.47, Page 29

=cut

sub kday_nearest {
    my ($date, $k) = @_;
    return kday_on_or_before( $date + 3, $k );
} # }}}

# sub kday_before {{{

=head2 kday_before

    $rd = kday_before( $date, $k );

Given a date, and a k, finds the kth day of the week (k=0 for Sunday,
and so on) that falls before the specified date.

Formula 1.48, Page 29

=cut

sub kday_before {
    my ($date, $k) = @_;
    return kday_on_or_before( $date - 1, $k );
} # }}}

# sub kday_after {{{

=head2 kday_after

    $rd = kday_after( $date, $k );

Given a date, and a k, finds the kth day of the week (k=0 for Sunday,
and so on) that falls before the specified date.

Formula 1.48, Page 29

=cut

sub kday_after {
    my ($date, $k) = @_;
    return kday_on_or_before( $date + 7, $k );
} # }}}

1;

