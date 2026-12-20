use strict;
use warnings;

my $path = shift @ARGV;
if (!defined $path) {
    die "Usage: perl count_lines.pl <file>\n";
}

open my $input, '<:encoding(UTF-8)', $path
    or die "Cannot open '$path': $!\n";

my $count = 0;
$count++ while <$input>;
close $input;

print "Number of lines: $count\n";
