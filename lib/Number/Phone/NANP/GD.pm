package Number::Phone::NANP::GD;

# numbering plan at http://www.itu.int/itudoc/itu-t/number/g/grd/84642.html

use strict;

use base 'Number::Phone::NANP';

use Number::Phone::Country;

# MUST be in format N.NNNN, see https://github.com/DrHyde/perl-modules-Number-Phone/issues/58
# MUST match version in Number::Phone, see https://github.com/DrHyde/perl-modules-Number-Phone/issues/173
our $VERSION = '4.0014';

my $cache = {};

# NB this module doesn't register itself, the NANP module should be
# used and will load this one as necessary

=head1 NAME

Number::Phone::NANP::GD - GD-specific methods for Number::Phone

=head1 DESCRIPTION

This class implements GD-specific methods for Number::Phone.  It is
a subclass of Number::Phone::NANP, which is in turn a subclass of
Number::Phone.  Number::Phone::NANP sits in the middle because all
NANP countries can share some significant chunks of code.  You should
never need to C<use> this module directly, as C<Number::Phone::NANP>
will load it automatically when needed.

=head1 SYNOPSIS

    use Number::Phone::NANP;
    
    my $phone_number = Number::Phone->new('+1 473 435 6872');
    # returns a Number::Phone::NANP::GD object
    
=head1 METHODS

The following methods from Number::Phone are overridden:

=over 4

=item regulator

Returns information aboutthe national telecomms regulator.

=cut

sub regulator { 'NTRC, http://www.ectel.int/grd/'; }

=back

=head1 BUGS/FEEDBACK

Please report bugs at L<https://github.com/DrHyde/perl-modules-Number-Phone/issues>, including, if possible, a test case.             

I welcome feedback from users.

=head1 LICENCE

You may use, modify and distribute this software under the same terms as
perl itself.

=head1 AUTHOR

David Cantrell E<lt>david@cantrell.org.ukE<gt>

Copyright 2026

=cut

1;
