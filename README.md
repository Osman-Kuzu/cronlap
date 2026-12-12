# cronlap

Two scheduled jobs can land on the same slot. cronlap finds exact minute and hour collisions in a small schedule file.

```
perl cronlap.pl schedule.txt
```

```
overlap: backup report at 0 *
```

Each row is name, minute, hour. It treats literal fields as slots and does not expand cron ranges.

```
perl test_cronlap.pl
```

Core Perl modules only.

What is not built yet is in [ROADMAP.md](ROADMAP.md): Ranges, lists, steps, time zones, and a full cron parser.
