
output "ssh_command" {
  description = "SSH command to connect to the compute instance"
  value       = "start session using : ssh -i ~/.ssh/oci_vpc1 ubuntu@${oci_core_instance.public.public_ip}"
}

