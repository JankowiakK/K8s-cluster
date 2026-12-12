# K8s Cluster (GitOps)

Repozytorium deklaratywnej konfiguracji klastra Kubernetes (Helm + Argo CD App-of-Apps) dla platformy `parking-platform`.

## Struktura

- `charts/app-service/` – uniwersalny chart Helm (DRY) dla mikroserwisów i frontendu (`Deployment`, `Service`, `ServiceAccount`, `ConfigMap`, `HPA`, `Ingress`, `NetworkPolicy`).
- `charts/postgres/` – chart `StatefulSet` dla PostgreSQL z wolumenem EBS `gp3` i inicjalizacją schematu bazy.
- `values/dev/`, `values/prod/` – pliki konfiguracji per moduł i środowisko (`parking-dev`, `parking-prod`).
- `external-values/monitoring.yaml` – konfiguracja zewnętrznego chartu `kube-prometheus-stack` (Prometheus + Grafana `13.2.8` z włączonym Git Sync).
- `argocd/` – definicje projektu `AppProject` oraz aplikacji App-of-Apps (`root-dev`, `root-prod`, `root-cluster`).

## Zasady GitOps

Argo CD synchronizuje stan klastra wyłącznie z gałęzi `main` (`targetRevision: main`). Środowisko `parking-dev` i warstwa `cluster` działają w trybie `automated` (`prune` + `selfHeal`), natomiast `parking-prod` wymaga ręcznej promocji (manual sync).
