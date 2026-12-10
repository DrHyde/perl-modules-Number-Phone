package Number::Phone::NANP::DO;

# numbering plan at http://www.itu.int/itudoc/itu-t/number/d/dom/81947.html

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

Number::Phone::NANP::DO - DO-specific methods for Number::Phone

=head1 DESCRIPTION

This class implements DO-specific methods for Number::Phone.  It is
a subclass of Number::Phone::NANP, which is in turn a subclass of
Number::Phone.  Number::Phone::NANP sits in the middle because all
NANP countries can share some significant chunks of code.  You should
never need to C<use> this module directly, as C<Number::Phone::NANP>
will load it automatically when needed.

=head1 SYNOPSIS

    use Number::Phone::NANP;
    
    my $phone_number = Number::Phone->new('+1 809 547 1000');
    # returns a Number::Phone::NANP::DO object
    
=head1 METHODS

The following methods from Number::Phone are overridden:

=over 4

=item is_tollfree

The Dominican Republic has its own toll-free numbers (presumably only
diallabled from within +1 809/829/849) with the D digit being 0 or 1.

=cut

sub is_tollfree {
    my $self = shift;
    if(${$self} =~ /^(\+1)?8[024]9[01]/) {
        return 1;
    }
    return $self->SUPER::is_tollfree();
}

=item regulator

Returns information about the national telecomms regulator.

=cut

sub regulator { 'Indotel, http://indotel.org.do/'; }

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
