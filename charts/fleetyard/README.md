# Fleetyard

Self-hosted GitHub Actions runners on Kubernetes, managed by ARC. Runner pods
are ephemeral and scale from zero to three jobs.

## Setup

Create a GitHub App, install it on your repository or organization, then create
the Kubernetes Secret in the `fleetyard` namespace. It must contain
`github_app_id`, `github_app_installation_id`, and
`github_app_private_key` (the PEM private key):

```sh
kubectl create namespace fleetyard
kubectl create secret generic fleetyard-github -n fleetyard \
  --from-literal=github_app_id='APP_ID' \
  --from-literal=github_app_installation_id='INSTALLATION_ID' \
  --from-file=github_app_private_key=/path/to/private-key.pem
```

Install the chart with your repository or organization URL:

```sh
helm upgrade --install fleetyard ./charts/fleetyard -n fleetyard \
  --set-string runners.githubConfigUrl=https://github.com/OWNER/REPO
```

Use `runs-on: fleetyard` in your workflow. Set `runners.maxRunners` in
`values.yaml` to change the concurrency limit.
