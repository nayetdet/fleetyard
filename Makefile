.PHONY: up down reset

CLUSTER_NAME ?= fleetyard

up:
	k3d cluster create "$(CLUSTER_NAME)"

down:
	k3d cluster delete "$(CLUSTER_NAME)"

reset:
	$(MAKE) down
	$(MAKE) up
