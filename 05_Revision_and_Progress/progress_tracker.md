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