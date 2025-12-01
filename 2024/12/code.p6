#!/usr/bin/env perl6

my @plots = 'input.txt'.IO.slurp.trim.lines.map(*.comb);
say 'part 1: ' ~ get-fence-cost(@plots);

#| gets the total cost of plot fencing
sub get-fence-cost (@plots) {
    my $cost = 0;
    my $height = @plots.elems;
    my $width = @plots[0].elems;
    for ((0 ..^ $height) X (0 ..^ $width)) -> ($y, $x) {
        my $plant = @plots[$y][$x];
        if $y == 0           || @plots[$y - 1][$x] ne $plant { $cost++; }; # check N
        if $x == $width - 1  || @plots[$y][$x + 1] ne $plant { $cost++; }; # check E
        if $y == $height - 1 || @plots[$y + 1][$x] ne $plant { $cost++; }; # check S
        if $x == 0           || @plots[$y][$x - 1] ne $plant { $cost++; }; # check W
    };
    return $cost;
};
# TODO: that's just perimeter, we need to do area * perimeter
# to get the map of contiguous areas
# for each cell
# if its xy are already marked as assigned to a group, stop
# otherwise, create a new group id (a1, b1, a2, etc.) and then recurse through adjacent
