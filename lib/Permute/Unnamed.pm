package Permute::Unnamed;

use 5.010001;
use strict 'subs', 'vars';
use warnings;

use Exporter qw(import);

# AUTHORITY
# DATE
# DIST
# VERSION

our @EXPORT = qw(
                    permute_unnamed
            );

sub permute_unnamed {
    my @args = @_;
    die "Please supply a non-empty list of arrayrefs" unless @args;

    for my $i (0 .. $#args) {
        die "arg[$i] cannot contain empty values" unless @{ $args[$i] };
    }
    my @res;
    my $code = '{ my @j;';
    for my $i (0..$#args) {
        $code .= " local \$main::_j$i;";
    }
    for my $i (0..$#args) {
        $code .= " for \$main::_j$i (0..". $#{$args[$i]} . ") {";
    }
    $code .= " my \$ary = []; for my \$i (0..". $#args . ") { \$ary->[\$i] = \$args[\$i][ \${\"main::_j\$i\"} ]; } push \@res, \$ary;";
    for my $i (0..$#args) {
        $code .= ' }';
    }
    $code .= " }";
    #say $code;
    eval $code; if ($@) { warn "$code\n"; die } ## no critic: BuiltinFunctions::ProhibitStringyEval
    wantarray ? @res : \@res;
}

1;
# ABSTRACT: Permute multiple-valued lists

=head1 SYNOPSIS

 use Permute::Unnamed;

 my @p = permute_unnamed([ 0, 1 ], [qw(foo bar baz)]);
 # => (
 #   [0, "foo"],
 #   [0, "bar"],
 #   [0, "baz"],
 #   [1, "foo"],
 #   [1, "bar"],
 #   [1, "baz"],
 # )


=head1 DESCRIPTION

This module is like L<Set::CrossProduct>, except that it allows only a single
argument.


=head1 FUNCTIONS

=head2 permute_unnamed(@list) => @list | $arrayref


=head1 SEE ALSO

L<Set::CrossProduct>

L<Permute::Named>, L<PERLANCAR::Permute::Named>, L<Permute::Named::Iter>

=cut
