#!/bin/bash

# Setup script for OCI configuration
# This script helps you generate terraform.tfvars from OCI credentials

set -e

echo "================================================"
echo "OCI Configuration Setup for OpenTofu"
echo "================================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if terraform.tfvars already exists
if [ -f "terraform.tfvars" ]; then
    echo -e "${YELLOW}Warning: terraform.tfvars already exists!${NC}"
    read -p "Do you want to overwrite it? (yes/no): " overwrite
    if [ "$overwrite" != "yes" ]; then
        echo "Exiting without changes."
        exit 0
    fi
fi

# Collect OCI information
echo "Please enter your OCI configuration details:"
echo ""

read -p "Tenancy OCID: " tenancy_ocid
read -p "User OCID: " user_ocid
read -p "API Key Fingerprint: " fingerprint
read -p "Private Key Path [~/.oci/oci_api_key.pem]: " private_key_path
private_key_path=${private_key_path:-~/.oci/oci_api_key.pem}

read -p "Region [us-ashburn-1]: " region
region=${region:-us-ashburn-1}

read -p "Compartment OCID (press Enter to use Tenancy OCID): " compartment_ocid
compartment_ocid=${compartment_ocid:-$tenancy_ocid}

echo ""
echo "Network Configuration:"
read -p "VCN CIDR Block [10.0.0.0/16]: " vcn_cidr
vcn_cidr=${vcn_cidr:-10.0.0.0/16}

read -p "Subnet CIDR Block [10.0.1.0/24]: " subnet_cidr
subnet_cidr=${subnet_cidr:-10.0.1.0/24}

echo ""
echo "Instance Configuration:"
echo "Choose instance shape:"
echo "  1) VM.Standard.E2.1.Micro (AMD, 1 OCPU, 1GB RAM)"
echo "  2) VM.Standard.A1.Flex (ARM, configurable)"
read -p "Choice [1]: " shape_choice
shape_choice=${shape_choice:-1}

if [ "$shape_choice" = "2" ]; then
    instance_shape="VM.Standard.A1.Flex"
    read -p "Number of OCPUs (max 4 for free tier) [2]: " ocpus
    ocpus=${ocpus:-2}
    read -p "Memory in GB (max 24 for free tier) [12]: " memory
    memory=${memory:-12}
else
    instance_shape="VM.Standard.E2.1.Micro"
fi

read -p "Instance Display Name [instance-free-tier]: " instance_name
instance_name=${instance_name:-instance-free-tier}

echo ""
echo "SSH Configuration:"
read -p "Path to SSH public key [~/.ssh/id_rsa.pub]: " ssh_key_path
ssh_key_path=${ssh_key_path:-~/.ssh/id_rsa.pub}

# Read SSH public key
if [ -f "$ssh_key_path" ]; then
    ssh_public_key=$(cat "$ssh_key_path")
else
    echo -e "${RED}Error: SSH public key not found at $ssh_key_path${NC}"
    echo "Please generate an SSH key pair first:"
    echo "  ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa"
    exit 1
fi

echo ""
read -p "Do you want to create an Autonomous Database? (yes/no) [no]: " create_db
create_db=${create_db:-no}

if [ "$create_db" = "yes" ]; then
    read -p "Database Display Name [adb-free-tier]: " db_name
    db_name=${db_name:-adb-free-tier}

    read -p "Database Name (alphanumeric, max 14 chars) [adbfreetier]: " db_db_name
    db_db_name=${db_db_name:-adbfreetier}

    while true; do
        read -s -p "Database Admin Password (12-30 chars, must include uppercase, lowercase, numbers): " db_password
        echo ""
        read -s -p "Confirm Password: " db_password_confirm
        echo ""

        if [ "$db_password" = "$db_password_confirm" ]; then
            break
        else
            echo -e "${RED}Passwords don't match. Please try again.${NC}"
        fi
    done
fi

# Create terraform.tfvars
echo ""
echo "Creating terraform.tfvars..."

cat > terraform.tfvars <<EOF
# OCI Authentication
tenancy_ocid     = "$tenancy_ocid"
user_ocid        = "$user_ocid"
fingerprint      = "$fingerprint"
private_key_path = "$private_key_path"
region           = "$region"
compartment_ocid = "$compartment_ocid"

# Network Configuration
vcn_cidr_block    = "$vcn_cidr"
subnet_cidr_block = "$subnet_cidr"

# Compute Instance Configuration
instance_shape        = "$instance_shape"
instance_display_name = "$instance_name"
EOF

if [ "$shape_choice" = "2" ]; then
    cat >> terraform.tfvars <<EOF
instance_shape_config_ocpus         = $ocpus
instance_shape_config_memory_in_gbs = $memory
EOF
fi

cat >> terraform.tfvars <<EOF

# SSH Public Key
ssh_public_key = "$ssh_public_key"

# OS Configuration
instance_os         = "Oracle Linux"
instance_os_version = "8"
EOF

if [ "$create_db" = "yes" ]; then
    cat >> terraform.tfvars <<EOF

# Autonomous Database
create_adb         = true
adb_display_name   = "$db_name"
adb_db_name        = "$db_db_name"
adb_admin_password = "$db_password"
EOF
fi

cat >> terraform.tfvars <<EOF

# Tags
freeform_tags = {
  "Environment" = "Development"
  "ManagedBy"   = "OpenTofu"
}
EOF

echo -e "${GREEN}✓ terraform.tfvars created successfully!${NC}"
echo ""
echo "Next steps:"
echo "  1. Review terraform.tfvars to ensure all values are correct"
echo "  2. Run: tofu init"
echo "  3. Run: tofu plan"
echo "  4. Run: tofu apply"
echo ""
echo -e "${YELLOW}Important: Keep terraform.tfvars secure and never commit it to git!${NC}"
