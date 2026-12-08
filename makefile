.PHONY: init check-deps

# We kick off the initialization and configuration of the process
init: check-deps
	./setup_external_secrets.sh


# We confirm that the required dependencies are installed and available
check-deps:
	@command -v helm >/dev/null || { echo "helm not found"; exit 1; }
	@command -v kubectl >/dev/null || { echo "kubectl not found"; exit 1; }
	@kubectl get nodes >/dev/null 2>&1 || { echo "k3s cluster not reachable"; exit 1; }
