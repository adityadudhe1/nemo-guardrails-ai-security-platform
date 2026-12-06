helm repo add bitnami https://charts.bitnami.com/bitnami

helm repo update

helm install postgres bitnami/postgresql \
  --namespace langfuse \
  --set auth.username=langfuse \
  --set auth.password=langfuse123 \
  --set auth.database=langfuse

kubectl get pods -n langfuse
