use strict; use warnings;
my $path = shift @ARGV // die "usage: perl cronlap.pl <schedule>\n"; open my $fh, '<', $path or die "$path: $!\n"; my @jobs;
while (my $line = <$fh>) { chomp $line; next if $line =~ /^\s*(?:#|$)/; my ($name,$minute,$hour) = split /\s+/, $line; push @jobs, [$name,$minute,$hour] if defined $hour; }
my $bad = 0; for my $i (0..$#jobs) { for my $j ($i+1..$#jobs) { next unless $jobs[$i][1] eq $jobs[$j][1] && $jobs[$i][2] eq $jobs[$j][2]; print "overlap: $jobs[$i][0] $jobs[$j][0] at $jobs[$i][1] $jobs[$i][2]\n"; $bad = 1; } } exit $bad;
