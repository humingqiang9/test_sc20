#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an initial array
my @array = ('apple', 'banana', 'cherry', 'date', 'elderberry');

print "Original array: @array\n";

# Manipulate the array: add an element
push @array, 'fig';

print "After adding 'fig': @array\n";

# Manipulate the array: remove an element
@array = grep { $_ ne 'banana' } @array;

print "After removing 'banana': @array\n";

# Manipulate the array: shuffle the elements
@array = shuffle(@array);

print "After shuffling: @array\n";

# Generate a random filename
my $random_filename = 'array_output_' . int(rand(10000)) . '.txt';

# Write the final array to the random filename
open my $fh, '>', $random_filename or die "Cannot open $random_filename: $!";
print $fh "Final array: @array\n";
close $fh;

print "Array saved to $random_filename\n";