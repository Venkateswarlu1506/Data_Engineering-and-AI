# Master Project — Enterprise Retail Data Platform

## Business scenario

Build a data platform for a retail business that needs trusted customer, product, order, payment, and inventory analytics. Data arrives through files, operational databases, APIs, and events.

## Target architecture

`Operational DBs / Files / APIs / Events → Azure Data Factory → ADLS Gen2 Bronze → Databricks & PySpark → Delta Silver / Gold → Snowflake → dbt → Power BI`

Cross-cutting capabilities:
- GitHub and CI/CD
- Azure Key Vault and managed identities
- Azure Monitor and Log Analytics
- Data quality checks, retries, idempotency, and recovery
- AI-assisted pipeline monitoring and root-cause analysis

## Implementation phases

1. Requirements, architecture, and data modelling
2. SQL, Python, and database foundations
3. ADF ingestion
4. ADLS Gen2 and Bronze layer
5. Databricks and PySpark processing
6. Delta Lake Silver and Gold
7. Snowflake ingestion and ELT
8. dbt transformations and tests
9. Incremental loading and CDC
10. Git and CI/CD
11. Security and governance
12. Monitoring and production troubleshooting
13. Streaming
14. AI agents for monitoring and troubleshooting
15. End-to-end deployment and production readiness

## Architecture decision record

For each significant decision, document the business and technical requirement, chosen technology and rationale, alternatives, cost/performance/operational/security trade-offs, and validation evidence.

## Delivery rule

Do not label a component production-ready merely because a tutorial or sample ran. Record implementation, tests, failure handling, monitoring, and limitations.
