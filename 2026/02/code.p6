#!/usr/bin/env perl6

my @program = 'input.txt'.IO.slurp.trim.comb;
say 'part 1: ' ~ count-distance('roygbv', 'r', @program);
say 'part 2: ' ~ maximize-distance('roygbv', 'r', @program);

#| gets the distances between each kind of waypoint
sub get-distances ($sequence) {
    my %distances;
    for $sequence.comb -> $start {
        my $track = ($sequence x 2).substr($sequence.index($start), $sequence.chars + 1);
        for $sequence.comb -> $end {
            %distances{$start}{$end} = $track.rindex($end) - $track.index($start);
        }
    }
    # creates (
    #     'r' => {'r' => 6, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5,},
    #     'o' => {'r' => 5, 'o' => 6, 'y' => 1, 'g' => 2, 'b' => 3, 'v' => 4,},
    #     'y' => {'r' => 4, 'o' => 5, 'y' => 6, 'g' => 1, 'b' => 2, 'v' => 3,},
    #     'g' => {'r' => 3, 'o' => 4, 'y' => 5, 'g' => 6, 'b' => 1, 'v' => 2,},
    #     'b' => {'r' => 2, 'o' => 3, 'y' => 4, 'g' => 5, 'b' => 6, 'v' => 1,},
    #     'v' => {'r' => 1, 'o' => 2, 'y' => 3, 'g' => 4, 'b' => 5, 'v' => 6,},
    # )
    return %distances;
};

#| counts the distance that the given program would cause the robot to travel along the waypoints
sub count-distance ($sequence, $start, @program) {
    my %distances = get-distances($sequence);
    my $waypoint = $start;
    my $distance = 0;
    for @program -> $step {
        $distance += %distances{$waypoint}{$step};
        $waypoint = $step;
    }
    return $distance;
};

#| counts the maximum distance that a rearrangement of the given program could cause the robot to travel along the waypoints
sub maximize-distance ($sequence, $start, @program) {
    # the max distance strat is just to bulk visit all the same ones, ordered in reverse (rrvvbb...)
    my $optimal = ($sequence x 2).substr($sequence.index($start) + 1, $sequence.chars).flip;
    my %counts = @program.Bag;
    my @rearranged = $optimal.comb.map({ $_ x (%counts{$_} || 0) }).join.comb;
    return count-distance($sequence, $start, @rearranged);
};
