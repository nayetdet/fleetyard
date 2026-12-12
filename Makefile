ifneq (,$(wildcard .env))
include .env
export \
	GITHUB_CONFIG_URL \
	GITHUB_APP_ID \
	GITHUB_APP_INSTALLATION_ID \
	GITHUB_APP_PRIVATE_KEY_BASE64
endif

.PHONY: up down reset

up:
	@if ! k3d cluster list fleetyard --no-headers | grep -q .; then \
		k3d cluster create fleetyard; \
	elif ! k3d cluster list fleetyard -o json | grep -q '"Status":"running"'; then \
		k3d cluster start fleetyard; \
	fi
	kubectl config use-context k3d-fleetyard
	kubectl create namespace fleetyard --dry-run=client -o yaml | kubectl apply -f -
	kubectl create secret generic fleetyard-github \
		--namespace fleetyard \
		--from-literal=github_app_id="$(GITHUB_APP_ID)" \
		--from-literal=github_app_installation_id="$(GITHUB_APP_INSTALLATION_ID)" \
		--from-literal=github_app_private_key="$$(printf '%s' "$$GITHUB_APP_PRIVATE_KEY_BASE64" | base64 -d)" \
		--dry-run=client -o yaml | kubectl apply -f -
	helm upgrade --install fleetyard ./charts/fleetyard \
		--namespace fleetyard \
		--set-string runners.githubConfigUrl="$(GITHUB_CONFIG_URL)"

down:
	k3d cluster delete fleetyard

reset:
	$(MAKE) down
	$(MAKE) up
