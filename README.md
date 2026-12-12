# Fleetyard

A lightweight, self-hosted infrastructure for on-demand, autoscaling GitHub Actions runners powered by Kubernetes and Actions Runner Controller.

## Requirements

- Docker, to run the local Kubernetes cluster
- `k3d`, `kubectl`, and Helm 3
- A GitHub App installed on the repository or organization that will use the runners

## GitHub App

Grant the permission for the scope where the runners will register:

| Runner scope | GitHub App permission |
| --- | --- |
| Organization | Organization **Self-hosted runners: Read and write** |
| Repository | Repository **Administration: Read and write** |

Keep Repository **Metadata: Read-only** enabled. See [GitHub's ARC authentication guide](https://docs.github.com/en/actions/how-tos/manage-runners/use-actions-runner-controller/authenticate-to-the-api).

## Environment

Copy the example file and fill in the GitHub App details:

```sh
cp .env.example .env
```

| Variable | Value |
| --- | --- |
| `GITHUB_CONFIG_URL` | `https://github.com/OWNER/REPO` or `https://github.com/ORG` |
| `GITHUB_APP_ID` | GitHub App ID |
| `GITHUB_APP_INSTALLATION_ID` | ID of the App installation |
| `GITHUB_APP_PRIVATE_KEY_BASE64` | Base64 encoded PEM private key |

Generate the private key value with:

```sh
base64 < private-key.pem | tr -d '\n'
```

Paste the output into `GITHUB_APP_PRIVATE_KEY_BASE64` in `.env`.

## Local cluster

```sh
make up
```

Workflows can target the scale set by name with `runs-on: fleetyard` or by its
`self-hosted` label. Delete the local cluster with `make down`.

## Resources

- [ARC runner scale sets](https://docs.github.com/en/actions/how-tos/manage-runners/use-actions-runner-controller/deploy-runner-scale-sets)
- [Actions Runner Controller](https://github.com/actions/actions-runner-controller)
