helm repo add bitnami https://charts.bitnami.com/bitnami

helm repo update

helm install clickhouse bitnami/clickhouse --namespace langfuse

kubectl get pods -n langfuse
