# Fleetyard

A lightweight, self-hosted infrastructure for on-demand, autoscaling GitHub Actions runners powered by Kubernetes and Actions Runner Controller.

## Start

```sh
cp .env.example .env
```

Fill in the GitHub App ID, installation ID, and repository or organization URL
in `.env`. Generate the private key value with:

```sh
printf 'GITHUB_APP_PRIVATE_KEY_BASE64=%s\n' "$(base64 < private-key.pem | tr -d '\n')"
```

Paste the output into `.env`, then run:

```sh
make up
```

Run `make down` to delete the local cluster.
