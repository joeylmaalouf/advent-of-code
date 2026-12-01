#!/usr/bin/env perl6

my @ids = 'input.txt'.IO.slurp.trim.split(rx/\s+/);
say 'part 1: ' ~ multiply-ids(@ids, False);
say 'part 2: ' ~ multiply-ids(@ids, True);

#| multiplies together the 3 most (or least, if inverted) common ids from the list
sub multiply-ids (@ids, $invert) {
    my @keys = @ids.Bag.sort({ ($invert ?? 1 !! -1) * $_.value })>>.key;
    return [*] @keys.head(3);
};
