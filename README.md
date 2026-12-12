# Fleetyard

A lightweight, self-hosted infrastructure for on-demand, autoscaling GitHub Actions runners powered by Kubernetes and Actions Runner Controller.

## Quick start

Requirements: `k3d`, `kubectl`, and Helm.

Install a GitHub App on the repository or organization that will use the
runners, then configure it in `.env`:

```sh
cp .env.example .env
```

Set the GitHub URL, App ID, installation ID, and Base64 PEM private key. Encode
the key with:

```sh
base64 < private-key.pem | tr -d '\n'
```

Start with `make up`; remove the local cluster with `make down`. Workflows use
the runner label `fleetyard`.

## Resources

- [ARC runner scale sets](https://docs.github.com/en/actions/how-tos/manage-runners/use-actions-runner-controller/deploy-runner-scale-sets)
- [Actions Runner Controller](https://github.com/actions/actions-runner-controller)
