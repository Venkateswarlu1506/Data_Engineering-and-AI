# Six-Month Day-Wise Data Engineering and AI Roadmap

**Target duration:** 180 learning days across approximately 26 weeks  
**Daily study time:** 30–60 minutes  
**Approach:** One topic at a time, practical coding, active recall, project implementation, and interview preparation.

## How to use this roadmap

- Days 1–5: focused learning and small exercises.
- Day 6: hands-on integration, revision, and interview practice.
- Day 7: rest or catch-up. The day numbers below are learning-session numbers, not necessarily calendar dates.
- Attempt assignments before opening worked solutions.
- Mark a topic complete only after independent implementation and review.
- Revise each topic on Day 0, 1, 3, 7, 15, and 30.
- Adjust the sequence when assessment results show a prerequisite needs more practice.

## Month 1 — SQL, Python, PySpark, and data fundamentals

| Day | Topic |
|---:|---|
| 1 | SQL window ranking: ROW_NUMBER, RANK, DENSE_RANK |
| 2 | Window aggregates, frames, LAG and LEAD |
| 3 | Top N records per group |
| 4 | SQL joins: INNER JOIN and LEFT JOIN |
| 5 | SQL joins: RIGHT JOIN, FULL OUTER JOIN, self joins and cross joins |
| 6 | Join practice, NULL behaviour, and interview revision |
| 7 | Rest / catch-up |
| 8 | GROUP BY, HAVING and aggregate functions |
| 9 | Subqueries: scalar, multi-row and correlated |
| 10 | Common Table Expressions and recursive CTE fundamentals |
| 11 | UNION, UNION ALL, INTERSECT and EXCEPT |
| 12 | CASE expressions, NULL handling and COALESCE |
| 13 | SQL business scenarios and interview practice |
| 14 | Rest / catch-up |
| 15 | SQL date and string functions |
| 16 | Deduplication and latest-record selection |
| 17 | Query execution plans and indexing fundamentals |
| 18 | SQL performance optimization |
| 19 | Database design and normalization |
| 20 | Retail data modelling: customers, orders and products |
| 21 | SQL assessment and revision |
| 22 | Python fundamentals: variables, data types and operators |
| 23 | Conditions, loops and functions |
| 24 | Lists, tuples, sets and dictionaries |
| 25 | String operations and comprehensions |
| 26 | Exception handling and debugging |
| 27 | File handling, CSV and JSON |
| 28 | Python revision and coding challenge |
| 29 | Python APIs, HTTP and requests |
| 30 | Python mini-project: retail order data processing |

## Month 2 — Azure and data ingestion

| Day | Topic |
|---:|---|
| 31 | Azure cloud fundamentals |
| 32 | Azure subscriptions, resource groups and regions |
| 33 | Azure Data Factory architecture |
| 34 | ADF pipelines, activities and datasets |
| 35 | Linked services and integration runtimes |
| 36 | Build the first ADF pipeline |
| 37 | ADF triggers and scheduling |
| 38 | Parameters and variables |
| 39 | Dynamic content and expressions |
| 40 | ForEach, If Condition and Lookup |
| 41 | Copy Activity and source-to-target mapping |
| 42 | ADF error handling and retries |
| 43 | ADF practical challenge |
| 44 | ADLS Gen2 architecture |
| 45 | Storage accounts, containers and directory design |
| 46 | Bronze layer folder and naming design |
| 47 | File formats: CSV, JSON and Parquet |
| 48 | ADF-to-ADLS ingestion |
| 49 | REST API ingestion |
| 50 | Pagination, authentication and API failures |
| 51 | Incremental ingestion fundamentals |
| 52 | Watermarks and control tables |
| 53 | Key Vault and secret management |
| 54 | Azure Functions fundamentals |
| 55 | ADF production pipeline mini-project |
| 56 | Month 2 assessment and revision |
| 57 | Synapse architecture fundamentals |
| 58 | Entra ID and Azure identity basics |
| 59 | Azure Monitor and Log Analytics introduction |
| 60 | Build and document the ingestion layer |

## Month 3 — Databricks, Spark and Delta Lake

| Day | Topic |
|---:|---|
| 61 | Big Data and distributed computing |
| 62 | Apache Spark architecture |
| 63 | Driver, executors and cluster managers |
| 64 | Spark jobs, stages and tasks |
| 65 | DAG and lazy evaluation |
| 66 | Transformations and actions |
| 67 | PySpark DataFrames |
| 68 | Reading CSV, JSON and Parquet |
| 69 | Select, filter and withColumn |
| 70 | Built-in functions and expressions |
| 71 | GroupBy and aggregations |
| 72 | PySpark joins |
| 73 | Window functions in PySpark |
| 74 | NULL handling and data cleansing |
| 75 | UDFs versus built-in functions |
| 76 | Partitioning and repartitioning |
| 77 | Shuffles and their impact |
| 78 | Broadcast joins |
| 79 | Data skew and mitigation |
| 80 | Caching and persistence |
| 81 | Adaptive Query Execution |
| 82 | Spark performance optimization |
| 83 | Delta Lake architecture |
| 84 | Delta tables and ACID transactions |
| 85 | Delta MERGE and upserts |
| 86 | Time Travel and schema evolution |
| 87 | Medallion architecture: Bronze, Silver and Gold |
| 88 | Unity Catalog and governance |
| 89 | Databricks streaming fundamentals |
| 90 | Implement the Databricks retail transformation pipeline |

## Month 4 — Snowflake and dbt

| Day | Topic |
|---:|---|
| 91 | Snowflake architecture |
| 92 | Virtual warehouses |
| 93 | Databases, schemas and tables |
| 94 | Internal and external stages |
| 95 | File formats |
| 96 | COPY INTO |
| 97 | Load errors and data validation |
| 98 | Snowpipe |
| 99 | Snowflake Streams |
| 100 | Snowflake Tasks |
| 101 | Dynamic Tables |
| 102 | Time Travel and Fail-safe |
| 103 | RBAC and access management |
| 104 | Warehouse cost optimization |
| 105 | Query performance optimization |
| 106 | Snowflake advanced SQL |
| 107 | Snowpark fundamentals |
| 108 | Stored procedures |
| 109 | Snowflake incremental loading |
| 110 | Snowflake CDC patterns |
| 111 | Databricks versus Snowflake transformations |
| 112 | dbt architecture and fundamentals |
| 113 | dbt models and sources |
| 114 | dbt materializations |
| 115 | dbt tests and data quality |
| 116 | dbt snapshots |
| 117 | Jinja and macros |
| 118 | Incremental dbt models |
| 119 | dbt documentation and lineage |
| 120 | Integrate Snowflake and dbt into the retail platform |

## Month 5 — DevOps, security, monitoring and streaming

| Day | Topic |
|---:|---|
| 121 | Git fundamentals |
| 122 | Branches and merging |
| 123 | GitHub repositories and pull requests |
| 124 | Conflict resolution |
| 125 | GitHub Actions fundamentals |
| 126 | CI/CD architecture |
| 127 | GitHub Actions for data pipelines |
| 128 | Azure DevOps fundamentals |
| 129 | Deployment environments and approvals |
| 130 | Infrastructure as Code fundamentals |
| 131 | Key Vault security patterns |
| 132 | Entra ID and managed identities |
| 133 | RBAC and least privilege |
| 134 | Unity Catalog security |
| 135 | Snowflake security and governance |
| 136 | Azure Monitor |
| 137 | Log Analytics and KQL |
| 138 | Pipeline monitoring and alerting |
| 139 | ADF failure troubleshooting |
| 140 | Databricks job failure troubleshooting |
| 141 | Snowflake performance and cost incidents |
| 142 | Retry, recovery and idempotency |
| 143 | Data quality and observability |
| 144 | Event Hubs architecture |
| 145 | Kafka and event streaming fundamentals |
| 146 | Structured Streaming |
| 147 | Checkpoints and watermarking |
| 148 | Late-arriving events and duplicates |
| 149 | Streaming failure recovery |
| 150 | Production engineering assessment |

## Month 6 — AI, master project and interviews

| Day | Topic |
|---:|---|
| 151 | LLM fundamentals |
| 152 | Prompt engineering |
| 153 | Embeddings |
| 154 | Vector databases |
| 155 | RAG architecture |
| 156 | Build a basic RAG application |
| 157 | Tool calling and function calling |
| 158 | AI agent architecture |
| 159 | LangChain fundamentals |
| 160 | LangGraph fundamentals |
| 161 | Azure AI services |
| 162 | AI-based pipeline monitoring |
| 163 | AI data quality agent |
| 164 | Automated root cause analysis |
| 165 | AI troubleshooting assistant |
| 166 | Agent evaluation, security and guardrails |
| 167 | Master project end-to-end integration |
| 168 | Project data quality and reconciliation |
| 169 | Project CI/CD deployment |
| 170 | Project monitoring and alerting |
| 171 | Project security and governance review |
| 172 | Project performance and cost optimization |
| 173 | Enterprise data engineering system design |
| 174 | Azure Data Engineer mock interview |
| 175 | Snowflake Data Engineer mock interview |
| 176 | Senior Data Engineer SQL and Python interview |
| 177 | PySpark and Databricks interview |
| 178 | Production troubleshooting interview |
| 179 | AI Data Engineer interview |
| 180 | Final project presentation and career readiness assessment |

## Master project — one continuous retail platform

All phases extend the same platform; do not create disconnected tutorial projects.

**Business entities:** customers, products, orders, payments, inventory, API data and events.

**Target architecture:**

`Sources → ADF → ADLS Bronze → Databricks/PySpark → Delta Silver/Gold → Snowflake → dbt → Power BI`

Cross-cutting implementation: GitHub, CI/CD, Key Vault, managed identities, Azure Monitor, Log Analytics, data quality, retries, idempotency, recovery and AI-assisted monitoring/troubleshooting.

### Project implementation phases

1. Requirements, architecture and data modelling.
2. SQL, Python and database foundations.
3. ADF ingestion.
4. ADLS Gen2 and Bronze layer.
5. Databricks and PySpark processing.
6. Delta Lake Silver and Gold.
7. Snowflake ingestion and ELT.
8. dbt transformations and tests.
9. Incremental loading and CDC.
10. Git and CI/CD.
11. Security and governance.
12. Monitoring and production troubleshooting.
13. Streaming.
14. AI agents for monitoring, quality and troubleshooting.
15. End-to-end deployment and production readiness.

## Learning and assessment rules

Every topic should include:
1. Simple definition and business requirement.
2. Real-world scenario and architecture flow.
3. Practical code explained line by line.
4. Connection to the retail platform.
5. Hands-on assignment; attempt before seeing the solution.
6. Production failures and troubleshooting.
7. Interview questions and revision questions.
8. Memory technique and spaced-revision dates.

**Coding progression:** guided example → partial hints → blank-screen implementation → debugging → production scenario.

**Readiness scale:**
- 1: Can recognize the concept.
- 2: Can explain it with help.
- 3: Can implement a basic example with occasional hints.
- 4: Can independently implement and debug common cases.
- 5: Can explain trade-offs and handle production scenarios.

A day is not considered mastered merely because the lesson was read. Require practical evidence and review.

## Current position

- Guided lessons completed: Day 1 (SQL window ranking), Day 2 (window aggregates, frames, LAG/LEAD), Day 3 (top N per group).
- Current next lesson: **Day 4 — SQL joins: INNER JOIN and LEFT JOIN**.
- Independent coding practice for Days 1–3 remains part of the revision backlog.
- Study target: 30–60 minutes per day.
- Calendar revision dates are maintained separately in `05_Revision_and_Progress/revision_schedule.md`.

## Important note

This is a target roadmap, not a guarantee of job readiness after 180 sessions. Pace and topic order may change based on coding assessments, available study time, project evidence and current job-market requirements. Validate version-sensitive cloud features against official documentation when each topic is taught.
