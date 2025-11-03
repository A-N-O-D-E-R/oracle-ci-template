# Example configuration for ARM-based instance (A1.Flex)
# This example uses the maximum Always Free Arm resources

# OCI Authentication (fill in your values)
tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
user_ocid        = "ocid1.user.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
fingerprint      = "aa:bb:cc:dd:ee:ff:00:11:22:33:44:55:66:77:88:99"
private_key_path = "~/.oci/oci_api_key.pem"
region           = "us-ashburn-1"
compartment_ocid = "ocid1.compartment.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"

# Network Configuration
vcn_cidr_block    = "10.0.0.0/16"
vcn_display_name  = "vcn-arm-instance"
subnet_cidr_block = "10.0.1.0/24"

# ARM Instance - Maximum Always Free allocation
instance_shape                      = "VM.Standard.A1.Flex"
instance_shape_config_ocpus         = 4   # Maximum free OCPUs
instance_shape_config_memory_in_gbs = 24  # Maximum free memory
instance_display_name               = "arm-instance-free"

# SSH Public Key
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQ... your-email@example.com"

# OS Configuration
instance_os         = "Oracle Linux"
instance_os_version = "8"

# Optional: Autonomous Database
create_adb = false

# Tags
freeform_tags = {
  "Environment" = "Development"
  "ManagedBy"   = "OpenTofu"
  "InstanceType" = "ARM"
}
