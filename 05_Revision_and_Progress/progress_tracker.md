# Learning Progress Tracker

Update this file after each learning session. Mark a topic complete only after practical work has been attempted and reviewed.

## Overall status

| Area | Status | Notes |
|---|---|---|
| SQL window functions | Core lesson completed; independent practice pending | Day 1 concepts and guided exercises reviewed |
| Python | Not started | |
| PySpark / Spark SQL | Not started | |
| Azure / ADF / ADLS | Not started | |
| Databricks / Delta Lake | Not started | |
| Snowflake | Not started | |
| dbt | Not started | |
| Git / CI/CD | Not started | |
| Monitoring / production engineering | Not started | |
| Streaming | Not started | |
| AI for data engineering | Not started | |
| Master retail platform | Planning documented; implementation not started | |

## Daily log

| Day | Topic | Concepts / work completed | Coding confidence (1–5) | Weak areas | Next action |
|---|---|---|---:|---|---|
| 1 — 2026-12-27 | SQL window functions | GROUP BY vs windows; OVER/PARTITION BY/ORDER BY; ROW_NUMBER, RANK, DENSE_RANK; CTE filtering; latest-record selection; tie-breakers; deduplication discussion | 3 | Reconstructing full syntax without prompts; choosing business timestamp vs ID; explaining deterministic ordering precisely | Day 1 independent syntax drill and revision on 2026-12-28 |

## Day 1 assessment

**Status:** Core lesson and guided practice completed. Do not treat the topic as fully mastered yet.

**Strengths**
- Understands that PARTITION BY creates independent groups.
- Correctly distinguishes RANK() and DENSE_RANK().
- Understands descending date ordering for latest-record selection.
- Understands why a tie-breaker is needed when exactly one row must win.

**Weak areas**
- Needs practice remembering the complete ROW_NUMBER() OVER (...) syntax.
- Needs to consistently choose the business timestamp for latest-record logic.
- Needs independent practice writing a complete CTE and outer filter without a template.

**Coding confidence:** 3/5 — can build the pattern with occasional guidance; independent reconstruction still needs practice.

## Completion criteria

A topic is complete when you can explain it simply, write a basic implementation without copying, debug a common failure, answer a practical interview question, and connect it to the master project.

## Confidence scale

- 1 — Cannot explain or write it yet.
- 2 — Understands the idea with substantial guidance.
- 3 — Can implement a basic example with occasional hints.
- 4 — Can independently implement and debug common cases.
- 5 — Can explain trade-offs and handle production scenarios.

## Day 2 — 2026-12-30

**Topic:** SQL window aggregates, window frames, LAG(), LEAD(), amount difference and percentage change.

**Guided practice completed**
- Built a running total using SUM() OVER (PARTITION BY ... ORDER BY ... ROWS BETWEEN ...).
- Explained cumulative frames versus bounded rolling frames.
- Correctly identified that 3 PRECEDING plus CURRENT ROW includes a maximum of four rows.
- Correctly described LAG() as previous-row value and LEAD() as next-row value, with business ordering.
- Built a CTE pattern to calculate current amount, previous amount and difference.
- Learned percentage-change calculation and NULLIF() protection for a zero denominator.
- Correctly calculated a 50% increase for 900 compared with 600.

**Assessment**
- Conceptual understanding: good in guided discussion.
- Coding confidence: 3/5 (provisional; full independent reconstruction and database execution remain pending).
- Weak areas: complete syntax reconstruction without copying; alias reuse in the same SELECT list; CTE naming consistency; dialect-specific decimal division; independent end-to-end query writing.

**Next action:** Complete Day 2 assignments independently, then revise Day 1 ranking functions and Day 2 window calculations on the scheduled recall dates.


## Day 3 — 2026-12-30

**Topic:** SQL top N records per group.

**Lesson covered**
- Used PARTITION BY to create independent ranking groups.
- Compared ROW_NUMBER(), RANK() and DENSE_RANK() tie behavior.
- Built a CTE pattern to calculate rank and filter in an outer query.
- Discussed deterministic tie-breakers, NULL handling, QUALIFY dialect support and ranking performance.

**Status:** Guided lesson completed; independent coding exercises pending.

**Coding confidence:** Not yet reassessed. Reassess after the learner completes Exercise A without copying.

**Next action:** Submit Exercise A (exactly two orders per customer), then attempt Exercise B (top two distinct amount levels).
