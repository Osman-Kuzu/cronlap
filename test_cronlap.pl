use strict; use warnings; use Test::More tests => 2;
open my $fh, '>', 'cronlap-test.txt' or die $!; print {$fh} "backup 0 *\nreport 0 *\ncleanup 30 *\n"; close $fh;
my $out = `perl cronlap.pl cronlap-test.txt`; is($? >> 8, 1, 'overlap fails'); like($out, qr/overlap: backup report at 0 \*/, 'pair'); unlink 'cronlap-test.txt';
