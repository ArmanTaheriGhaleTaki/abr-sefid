export KUBECONFIG := ../ansible/inventory/mycluster/artifacts/admin.conf

.PHONY: namespace nfs mysql nginx verify all

all: namespace nfs mysql nginx verify
	@echo "=== All deployments completed ==="

namespace: 
	# Create namespace first
	kubectl apply -f namespace/namespace.yaml 

nfs:
	# Deploy NFS service and storage
	kubectl apply -f storage/nfs-service.yaml 
	kubectl apply -f storage/persistent-volume.yaml 

mysql:
	# Deploy MySQL
	kubectl apply -f mysql/secrets.yaml 
	kubectl apply -f mysql/headless-service.yaml 
	kubectl apply -f mysql/statefulset.yaml 

nginx: 
	# Deploy NGINX
	kubectl apply -f nginx/deployment.yaml 
	kubectl apply -f nginx/service.yaml 
	kubectl apply -f nginx/hpa.yaml 
	kubectl apply -f nginx/ingress.yaml 

verify: 
	# Verify deployments
	kubectl get all -n devops-task 
	kubectl get pv,pvc -n devops-task 
	kubectl get hpa -n devops-task