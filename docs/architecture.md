# Architecture decisions

```mermaid
flowchart LR
  A[Synthetic generator] --> B[SQLite local analytics]
  B --> C[SQL marts]
  C --> D[JSON metrics]
  E[PostgreSQL standalone lab] -. future integration .-> C
  F[Airflow example] -. optional dbt path .-> G[DuckDB]
```

The local demo prioritizes repeatability without paid cloud infrastructure. PostgreSQL is a separate infrastructure exercise. MinIO, Trino, Iceberg and Kubernetes are future extensions, not deployed components. Bind database ports to loopback, keep secrets in local environment files and never publish real credentials.
