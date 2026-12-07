<div align="center">

<picture>
  <source media="(prefers-reduced-motion: reduce)" srcset="assets/project-cover-static.svg">
  <img src="assets/project-cover-motion.svg" alt="Data Infrastructure — animated isometric data platform scene" width="100%">
</picture>

[View full animated cover](assets/project-cover-motion.svg?raw=true)

![Docker](https://img.shields.io/badge/Docker-2563eb?style=for-the-badge) ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-2563eb?style=for-the-badge) ![SQL](https://img.shields.io/badge/SQL-2563eb?style=for-the-badge)

**Independent portfolio laboratory · Synthetic lending data · MVP**

[Infrastructure](https://github.com/Danny2501-python/enterprise-data-infrastructure) · [Data Serving](https://github.com/Danny2501-python/enterprise-data-serving) · [DataOps](https://github.com/Danny2501-python/enterprise-data-ops)

</div>

## Portfolio Edition / Kubernetes sandbox

The independent [PostgreSQL Helm chart](helm/portfolio-db/) adds a single-node StatefulSet, persistent volume, headless Service and a reference to a pre-existing Kubernetes Secret. It does not expose an ingress or embed credentials.

**Status:** chart source reviewed; Helm lint and live Kubernetes deployment not verified. Docker initialization remains separate.

## 01 / Platform overview

A reproducible database foundation for an independent synthetic lending analytics lab. The PostgreSQL deployment is a standalone infrastructure exercise; the companion serving pipeline runs locally on SQLite or DuckDB.

| Layer | Implementation | Engineering focus |
| :--- | :--- | :--- |
| Runtime | Docker Compose | Repeatable local setup |
| Storage | PostgreSQL 16 + persistent volume | Data persistence |
| Raw layer | `raw.loan_snapshot` | Types, keys and constraints |
| Serving | `analytics.segment_exposure` | Exposure aggregation |
| Security | Loopback binding, environment variables | No real credentials in Git |
| CI | GitHub Actions workflow | Database smoke test (run status not verified) |

## 02 / Architecture

```mermaid
flowchart LR
  U[Local developer] --> C[Docker Compose]
  C --> P[PostgreSQL 16]
  P --> R[raw.loan_snapshot]
  R --> A[analytics.segment_exposure]
  P --> V[(Persistent volume)]
```

## 03 / Quick start

Copy `.env.example` to `.env` and set a unique local password.

```sh
docker compose up -d
docker compose ps
docker compose exec -T postgres psql -U portfolio -d portfolio -c 'SELECT * FROM analytics.segment_exposure;'
```

Schema initialization runs on first startup. The view is empty until you load your own synthetic data.

## 04 / Repository map

| Path | Purpose |
| :--- | :--- |
| [compose.yaml](compose.yaml) | Database service and health check |
| [init/001_schema.sql](init/001_schema.sql) | Database objects and constraints |
| [docs/architecture.md](docs/architecture.md) | Architecture decisions |
| [.github/workflows/ci.yml](.github/workflows/ci.yml) | CI smoke-test definition |

## 05 / Roadmap & verification

- [x] Docker Compose, PostgreSQL schema and health check defined
- [x] CI workflow defined
- [ ] Confirm Docker smoke test result
- [ ] Integrate PostgreSQL with serving pipeline
- [ ] Lakehouse: MinIO, Iceberg, Trino
- [x] Kubernetes Helm sandbox chart defined
- [ ] Verify Helm/Kubernetes deployment and add monitoring

---

*Personal demonstration project. No employer source code, credentials or private data.*
