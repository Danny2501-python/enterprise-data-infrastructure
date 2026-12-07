# Kubernetes sandbox
New independent Helm example. Create the `portfolio-db-auth` Secret (key `password`) securely in a dedicated local namespace using your approved secret manager. Do not commit its value. Then `helm lint .` and `helm install portfolio . -n portfolio`. Requires a cluster and working PVC storage provisioner. Service is cluster-internal. No ingress. This single-node sandbox is not a production security configuration; Helm/Kubernetes runtime has not been tested here. Existing Docker schema initialization is separate.

Future reference modules: Kafka, Spark, Iceberg REST catalog, object storage, distributed SQL and Airflow; these are not implemented by this chart.
