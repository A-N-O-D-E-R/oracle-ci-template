# OCI Provider Variables
variable "tenancy_ocid" {
  description = "The OCID of your tenancy"
  type        = string
}

variable "user_ocid" {
  description = "The OCID of the user"
  type        = string
}

variable "fingerprint" {
  description = "The fingerprint of the API key"
  type        = string
}

variable "private_key_path" {
  description = "The path to the private key file"
  type        = string
  default     = "~/.oci/oci_api_key.pem"
}

variable "region" {
  description = "The OCI region"
  type        = string
  default     = "us-ashburn-1"
}

# Compartment Variables
variable "compartment_ocid" {
  description = "The OCID of the compartment where resources will be created"
  type        = string
}

# VCN Variables
variable "vcn_cidr_block" {
  description = "CIDR block for the VCN"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vcn_display_name" {
  description = "Display name for the VCN"
  type        = string
  default     = "vcn-free-tier"
}

variable "subnet_cidr_block" {
  description = "CIDR block for the subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# Compute Instance Variables
variable "instance_shape" {
  description = "Shape of the compute instance (Always Free: VM.Standard.E2.1.Micro or VM.Standard.A1.Flex)"
  type        = string
  default     = "VM.Standard.E2.1.Micro"
}

variable "instance_shape_config_ocpus" {
  description = "Number of OCPUs for flex shapes (A1.Flex allows up to 4 OCPUs free)"
  type        = number
  default     = 1
}

variable "instance_shape_config_memory_in_gbs" {
  description = "Amount of memory in GBs for flex shapes (A1.Flex allows up to 24GB free)"
  type        = number
  default     = 6
}

variable "instance_display_name" {
  description = "Display name for the compute instance"
  type        = string
  default     = "instance-free-tier"
}

variable "ssh_public_key" {
  description = "SSH public key for instance access"
  type        = string
}

# OS Image Variables
variable "instance_os" {
  description = "Operating system for the instance"
  type        = string
  default     = "Oracle Linux"
}

variable "instance_os_version" {
  description = "Operating system version"
  type        = string
  default     = "8"
}

# Autonomous Database Variables (Optional)
variable "create_adb" {
  description = "Whether to create an Autonomous Database (Always Free)"
  type        = bool
  default     = false
}

variable "adb_display_name" {
  description = "Display name for the Autonomous Database"
  type        = string
  default     = "adb-free-tier"
}

variable "adb_db_name" {
  description = "Database name (alphanumeric only, max 14 characters)"
  type        = string
  default     = "adbfreetier"
}

variable "adb_admin_password" {
  description = "Admin password for the Autonomous Database (12-30 characters, must include uppercase, lowercase, and numbers)"
  type        = string
  sensitive   = true
  default     = ""
}

# Tags
variable "freeform_tags" {
  description = "Free-form tags for resources"
  type        = map(string)
  default = {
    "Environment" = "Development"
    "ManagedBy"   = "OpenTofu"
  }
}
