SERVICES := gateway immich seafile llm media vault monitor
NODES := pve01 pve02

.PHONY: plan apply gateway $(addprefix plan-,$(SERVICES) $(NODES)) $(addprefix apply-,$(SERVICES) $(NODES))

plan:
	cd tofu && direnv exec . tofu plan
	cd ansible && ansible-playbook playbooks/site.yml --check --diff

apply:
	cd tofu && direnv exec . tofu apply
	cd ansible && ansible-playbook playbooks/site.yml

# One service (eg. make plan-immich / make apply-immich)
$(addprefix plan-,$(SERVICES)): plan-%:
	cd tofu && direnv exec . tofu plan -target=module.$*
	cd ansible && ansible-playbook playbooks/$*.yml --check --diff

$(addprefix apply-,$(SERVICES)): apply-%:
	cd tofu && direnv exec . tofu apply -target=module.$*
	cd ansible && ansible-playbook playbooks/$*.yml

# Proxmox nodes (ansible only): runs every site.yml play that targets the node
$(addprefix plan-,$(NODES)): plan-%:
	cd ansible && ansible-playbook playbooks/site.yml --limit $* --check --diff

$(addprefix apply-,$(NODES)): apply-%:
	cd ansible && ansible-playbook playbooks/site.yml --limit $*
