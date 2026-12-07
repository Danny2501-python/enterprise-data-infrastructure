# Enterprise Data Infrastructure

Independent portfolio laboratory for a synthetic lending data platform. No employer code, data or credentials.

## Quick start
Copy .env.example to .env, set a unique local password, then run `docker compose up -d` and `docker compose ps`. PostgreSQL initializes raw.loan_snapshot and analytics.segment_exposure on first startup. Ports are restricted to loopback.

## Architecture
See docs/architecture.md. This is a standalone PostgreSQL lab; the serving project currently runs SQLite or DuckDB. Lakehouse and Kubernetes are planned extensions, not verified deployments.

Companion projects: [Serving](https://github.com/Danny2501-python/enterprise-data-serving) · [DataOps](https://github.com/Danny2501-python/enterprise-data-ops).
