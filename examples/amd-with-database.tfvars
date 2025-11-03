# Example configuration for AMD instance with Autonomous Database
# This uses E2.1.Micro (AMD) instance + Autonomous Database (both Always Free)

# OCI Authentication (fill in your values)
tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
user_ocid        = "ocid1.user.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
fingerprint      = "aa:bb:cc:dd:ee:ff:00:11:22:33:44:55:66:77:88:99"
private_key_path = "~/.oci/oci_api_key.pem"
region           = "us-ashburn-1"
compartment_ocid = "ocid1.compartment.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"

# Network Configuration
vcn_cidr_block    = "10.0.0.0/16"
vcn_display_name  = "vcn-app-with-db"
subnet_cidr_block = "10.0.1.0/24"

# AMD Instance (Always Free - E2.1.Micro)
instance_shape        = "VM.Standard.E2.1.Micro"
instance_display_name = "app-server"

# SSH Public Key
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQ... your-email@example.com"

# OS Configuration
instance_os         = "Oracle Linux"
instance_os_version = "8"

# Autonomous Database (Always Free)
create_adb       = true
adb_display_name = "myapp-database"
adb_db_name      = "myappdb"
# Set a strong password: 12-30 characters, uppercase, lowercase, and numbers
adb_admin_password = "MySecurePassword123!"

# Tags
freeform_tags = {
  "Environment" = "Development"
  "ManagedBy"   = "OpenTofu"
  "Project"     = "WebApp"
}
