#!/usr/bin/env perl6

my @turns = 'input.txt'.IO.slurp.trim.split(rx/\s+/).map({ [substr($_, 0, 1) eq 'L' ?? -1 !! 1, substr($_, 1)] });
say 'part 1: ' ~ count-zeroes(@turns, False);
say 'part 2: ' ~ count-zeroes(@turns, True);

#| gets the number of times the dial points at 0
sub count-zeroes (@turns, $include-passes) {
    my $dial = 50;
    my $count = 0;
    for @turns -> $turn {
        my ($multiplier, $magnitude) = $turn;
        if ($include-passes) {
            # if we're including passing by 0, we'll need to add to the counter for every full spin (increments of 100)
            $count += ($magnitude / 100).floor;
            $magnitude %= 100;
            my $prior = $dial;
            $dial += $multiplier * $magnitude;
            # as well as for any case that crosses the lower or upper boundary (other than the ones that already started at exactly the boundary)
            if (($prior > 0 && $dial < 0) || 100 < $dial) {
                ++$count;
            }
        }
        else {
            $dial += $multiplier * $magnitude;
        }
        $dial %= 100;
        # count the dial actually landing on 0
        if ($dial == 0) { ++$count; }
    }
    return $count;
};
