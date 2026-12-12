# cronlap

Two scheduled jobs can land on the same slot. cronlap finds exact minute and hour collisions in a small schedule file.

```
perl cronlap.pl schedule.txt
```

```
overlap: backup report at 0 *
```

## How it works

cronlap reads rows containing a job name, minute, and hour, then compares every pair of literal slots. It prints the names that share a slot and exits 1 when it finds an overlap. The current parser leaves ranges and other cron expressions as written.

```
perl test_cronlap.pl
```

Core Perl modules only.

Further work is tracked in [ROADMAP.md](ROADMAP.md).
