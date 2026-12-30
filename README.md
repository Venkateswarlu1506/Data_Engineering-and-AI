# Data_Engineering-and-AI

A comprehensive six-month, hands-on learning journey covering Senior Data Engineering, Azure, Databricks, Snowflake, PySpark, SQL, Python, dbt, DevOps, and AI Engineering. This repository contains daily learning notes, practical coding assignments, interview preparation, system design, and an end-to-end enterprise retail data engineering project.

## Objectives

- Strengthen SQL, Python, PySpark, and Spark SQL coding skills.
- Build practical Azure Data Factory, ADLS Gen2, and Databricks pipelines.
- Implement Delta Lake medallion architecture and reliable incremental ingestion.
- Develop Snowflake ELT and dbt transformation projects.
- Apply Git, CI/CD, security, governance, monitoring, and production support practices.
- Add AI-assisted data quality, pipeline monitoring, and troubleshooting capabilities.

## Repository structure

| Folder | Purpose |
|---|---|
| `01_Learning/` | Daily concepts, explanations, architecture, syntax, and code examples |
| `02_Assignments/` | Hands-on exercises and coding challenges |
| `03_Interview_Questions/` | Theory, coding, scenario, and system-design questions |
| `04_Master_Project/` | End-to-end enterprise retail data platform |
| `05_Revision_and_Progress/` | Active recall, spaced revision, progress, and weak areas |
| `06_System_Design/` | Architecture exercises and design decisions |

## Six-month roadmap

The complete **180-session day-wise plan** is maintained in the [Detailed Data Engineering and AI Roadmap](00_Roadmap/180_Day_Data_Engineering_AI_Roadmap.md). It includes the topic for every learning day, project phases, learning workflow, and readiness criteria.

1. **Month 1 — Fundamentals:** SQL, Python, PySpark, databases, and data engineering foundations.
2. **Month 2 — Azure ingestion:** Azure Data Factory, ADLS Gen2, and ingestion patterns.
3. **Month 3 — Databricks:** Spark, PySpark, Delta Lake, and medallion architecture.
4. **Month 4 — Warehouse and analytics engineering:** Snowflake, advanced SQL, and dbt.
5. **Month 5 — Production engineering:** Git, CI/CD, security, governance, monitoring, and streaming.
6. **Month 6 — AI and readiness:** AI agents, end-to-end deployment, system design, and interviews.

The roadmap will be adjusted based on practical performance and revision results. A topic is mastered only after independent coding, troubleshooting, and review.

## Master project: Enterprise retail data platform

The project uses customers, products, orders, payments, inventory, APIs, and events.

**Target architecture**

`Sources → Azure Data Factory → ADLS Gen2 Bronze → Databricks / PySpark → Delta Silver & Gold → Snowflake → dbt → Power BI`

GitHub, CI/CD, Key Vault, Azure Monitor, and Log Analytics support the platform. AI capabilities will be added for pipeline monitoring, data quality, and troubleshooting.

## Daily learning workflow

1. Learn one topic in a focused session.
2. Record concepts and examples in `01_Learning/`.
3. Attempt exercises in `02_Assignments/` before viewing solutions.
4. Practice interview questions in `03_Interview_Questions/`.
5. Review feedback, record weak areas, and schedule revisions.
6. Commit completed work with a clear Git commit message.

## Study approach

- Target study time: 30–60 minutes per day.
- Prioritize writing and debugging code independently over memorizing syntax.
- Use active recall and spaced revision on Day 0, 1, 3, 7, 15, and 30.
- Document production failures, troubleshooting steps, and architectural trade-offs.
- Represent prior professional experience accurately; distinguish existing experience from newly completed hands-on work.

## Progress

See [the progress tracker](05_Revision_and_Progress/progress_tracker.md) and [revision schedule](05_Revision_and_Progress/revision_schedule.md).

> This is a practical learning portfolio. Project components will be marked complete only after they have been implemented and tested.
