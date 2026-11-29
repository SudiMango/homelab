.PHONY: gateway
gateway:
	cd tofu && tofu apply
	cd ansible && ansible-playbook playbooks/gateway.yml