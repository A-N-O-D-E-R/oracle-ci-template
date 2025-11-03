# VCN Outputs
output "vcn_id" {
  description = "OCID of the VCN"
  value       = oci_core_vcn.vcn.id
}

output "vcn_cidr_blocks" {
  description = "CIDR blocks of the VCN"
  value       = oci_core_vcn.vcn.cidr_blocks
}

# Subnet Outputs
output "subnet_id" {
  description = "OCID of the public subnet"
  value       = oci_core_subnet.public_subnet.id
}

# Instance Outputs
output "instance_id" {
  description = "OCID of the compute instance"
  value       = oci_core_instance.instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the compute instance"
  value       = oci_core_instance.instance.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the compute instance"
  value       = oci_core_instance.instance.private_ip
}

output "instance_state" {
  description = "State of the compute instance"
  value       = oci_core_instance.instance.state
}

# Autonomous Database Outputs
output "adb_id" {
  description = "OCID of the Autonomous Database"
  value       = var.create_adb ? oci_database_autonomous_database.adb[0].id : null
}

output "adb_connection_string" {
  description = "Connection string for the Autonomous Database"
  value       = var.create_adb ? oci_database_autonomous_database.adb[0].connection_strings[0].profiles[0].value : null
}

# SSH Connection Command
output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i <path-to-private-key> opc@${oci_core_instance.instance.public_ip}"
}
