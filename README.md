# Stateless Observability — Terraform exercise

**Overview**

- **Purpose**: Deploy a small, public-facing compute instance on OCI in a dedicated VCN for hands-on learning with Terraform and OCI provider.
- **Outcome**: VCN, subnet, internet gateway, route table, network security group (SSH/HTTP), and one compute instance with public IP.

**Architecture**

- Single VCN with one public subnet.
- Internet Gateway + Route Table for outbound access.
- Network Security Group allowing SSH (22) and HTTP (80).
- One compute instance (`oci_core_instance`) with a public IP and SSH key injected via instance metadata.

**Resources Created**

- VCN: small /16 network ([terraform/main.tf](terraform/main.tf))
- Subnet: public subnet ([terraform/subnets.tf](terraform/subnets.tf))
- Internet Gateway: ([terraform/igw.tf](terraform/igw.tf))
- Route Table: default route to IGW ([terraform/route_tables.tf](terraform/route_tables.tf))
- Network Security Group and rules: SSH/HTTP/egress ([terraform/security_group.tf](terraform/security_group.tf))
- Compute instance: Ubuntu server with injected SSH key ([terraform/instance.tf](terraform/instance.tf))
- Remote backend bucket config in `backend/` (remote state) ([backend/bucket_remote_state.tf](backend/bucket_remote_state.tf))

**Important files**

- **Provider & backend**: [terraform/providers.tf](terraform/providers.tf) and [backend/providers.tf](backend/providers.tf)
- **Variables**: [terraform/variables.tf](terraform/variables.tf)
- **Outputs**: [terraform/output.tf](terraform/output.tf)

**How to use**

- Prerequisites: Terraform installed, OCI credentials configured (CLI or env vars) and an SSH keypair for instance access.

- Initialize and apply:

```bash
cd terraform
terraform init
terraform apply -auto-approve
```

- Get the SSH command (after `terraform refresh` or apply finishes):

```bash
terraform refresh
terraform output ssh_command
```

Example (manual):

```bash
ssh -i ~/.ssh/oci_vpc1 ubuntu@<public-ip-from-terraform-output>
```

**Notes & gotchas**

- The `key_path` variable points to the public key file (default: `/home/aimandani/.ssh/oci_vpc1.pub`). The SSH command uses the private key (same basename without `.pub`) in `~/.ssh/`.
- If Terraform attempts to update the instance shape or display name you may see plan changes; changing shape may require stopping the instance.

**Troubleshooting**

- Error: `404-NotAuthorizedOrNotFound` on UpdateInstance
  - Likely causes: Terraform is using different OCI credentials/profile than your working OCI CLI, or the Terraform principal lacks IAM policy permission to manage instances.
  - Quick checks:

```bash
# show provider usage
terraform providers
# check env vars
env | grep -E 'OCI|TF_VAR'
# verify the instance exists with the OCI CLI
oci compute instance get --instance-id <instance-ocid>
```

- Example IAM policy to allow updates:

```
Allow group TerraformUsers to manage instance-family in compartment <CompartmentName>
```

**Next steps & improvements**

- Add more outputs (private IP, subnet id) as needed.
- Harden NSG rules to restrict SSH to your IP.

If you want, I can: run `terraform refresh` and print the SSH command, or add a README section showing how to create the SSH keypair used by this exercise.
