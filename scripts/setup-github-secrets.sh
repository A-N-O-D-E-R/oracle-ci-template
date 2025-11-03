#!/bin/bash

# Helper script to display GitHub secrets configuration
# This script generates the commands you need to run to set up GitHub secrets

set -e

echo "================================================"
echo "GitHub Secrets Setup Helper"
echo "================================================"
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "This script will help you set up GitHub secrets for CI/CD."
echo ""

# Check if gh CLI is installed
if command -v gh &> /dev/null; then
    echo -e "${GREEN}✓ GitHub CLI (gh) is installed${NC}"
    echo ""

    # Check if user is authenticated
    if gh auth status &> /dev/null; then
        echo -e "${GREEN}✓ You are authenticated with GitHub CLI${NC}"
        echo ""

        read -p "Do you want to automatically set secrets using gh CLI? (yes/no): " use_gh
        if [ "$use_gh" = "yes" ]; then
            AUTO_MODE=true
        else
            AUTO_MODE=false
        fi
    else
        echo -e "${YELLOW}⚠ You are not authenticated with GitHub CLI${NC}"
        echo "Run: gh auth login"
        echo ""
        AUTO_MODE=false
    fi
else
    echo -e "${YELLOW}⚠ GitHub CLI (gh) is not installed${NC}"
    echo "Install it from: https://cli.github.com/"
    echo ""
    AUTO_MODE=false
fi

# Read terraform.tfvars if it exists
if [ -f "terraform.tfvars" ]; then
    echo "Reading values from terraform.tfvars..."
    echo ""

    # Extract values (basic parsing)
    tenancy_ocid=$(grep 'tenancy_ocid' terraform.tfvars | cut -d'"' -f2)
    user_ocid=$(grep 'user_ocid' terraform.tfvars | cut -d'"' -f2)
    fingerprint=$(grep 'fingerprint' terraform.tfvars | cut -d'"' -f2)
    private_key_path=$(grep 'private_key_path' terraform.tfvars | cut -d'"' -f2)
    region=$(grep 'region' terraform.tfvars | cut -d'"' -f2)
    compartment_ocid=$(grep 'compartment_ocid' terraform.tfvars | cut -d'"' -f2)
else
    echo -e "${YELLOW}⚠ terraform.tfvars not found${NC}"
    echo "Please run ./scripts/setup-oci-config.sh first or manually enter values."
    echo ""

    read -p "Tenancy OCID: " tenancy_ocid
    read -p "User OCID: " user_ocid
    read -p "Fingerprint: " fingerprint
    read -p "Private Key Path: " private_key_path
    read -p "Region: " region
    read -p "Compartment OCID: " compartment_ocid
fi

read -p "SSH Public Key Path [~/.ssh/id_rsa.pub]: " ssh_pub_path
ssh_pub_path=${ssh_pub_path:-~/.ssh/id_rsa.pub}

# Read SSH public key
if [ -f "$ssh_pub_path" ]; then
    ssh_public_key=$(cat "$ssh_pub_path")
else
    echo -e "${YELLOW}⚠ SSH public key not found, you'll need to set it manually${NC}"
    ssh_public_key=""
fi

# Read private key
private_key_path_expanded="${private_key_path/#\~/$HOME}"
if [ -f "$private_key_path_expanded" ]; then
    oci_private_key=$(cat "$private_key_path_expanded")
else
    echo -e "${YELLOW}⚠ OCI private key not found at $private_key_path${NC}"
    oci_private_key=""
fi

echo ""
echo "================================================"

if [ "$AUTO_MODE" = true ]; then
    echo "Setting GitHub secrets automatically..."
    echo ""

    # Set secrets using gh CLI
    echo "$tenancy_ocid" | gh secret set OCI_TENANCY_OCID
    echo "$user_ocid" | gh secret set OCI_USER_OCID
    echo "$fingerprint" | gh secret set OCI_FINGERPRINT
    echo "$oci_private_key" | gh secret set OCI_PRIVATE_KEY
    echo "$region" | gh secret set OCI_REGION
    echo "$compartment_ocid" | gh secret set OCI_COMPARTMENT_OCID
    echo "$ssh_public_key" | gh secret set SSH_PUBLIC_KEY

    echo -e "${GREEN}✓ All secrets have been set!${NC}"
    echo ""
    echo "You can verify by running: gh secret list"
else
    echo "Manual Setup Instructions"
    echo "================================================"
    echo ""
    echo "Go to your GitHub repository:"
    echo "  Settings → Secrets and variables → Actions → New repository secret"
    echo ""
    echo "Create the following secrets:"
    echo ""

    echo -e "${BLUE}1. OCI_TENANCY_OCID${NC}"
    echo "   Value: $tenancy_ocid"
    echo ""

    echo -e "${BLUE}2. OCI_USER_OCID${NC}"
    echo "   Value: $user_ocid"
    echo ""

    echo -e "${BLUE}3. OCI_FINGERPRINT${NC}"
    echo "   Value: $fingerprint"
    echo ""

    echo -e "${BLUE}4. OCI_REGION${NC}"
    echo "   Value: $region"
    echo ""

    echo -e "${BLUE}5. OCI_COMPARTMENT_OCID${NC}"
    echo "   Value: $compartment_ocid"
    echo ""

    echo -e "${BLUE}6. SSH_PUBLIC_KEY${NC}"
    if [ -n "$ssh_public_key" ]; then
        echo "   Value: $ssh_public_key"
    else
        echo "   Value: <your SSH public key>"
    fi
    echo ""

    echo -e "${BLUE}7. OCI_PRIVATE_KEY${NC}"
    if [ -n "$oci_private_key" ]; then
        echo "   Value: (Your OCI private key - see below)"
        echo ""
        echo "   Copy the entire content including:"
        echo "   -----BEGIN RSA PRIVATE KEY-----"
        echo "   <key content>"
        echo "   -----END RSA PRIVATE KEY-----"
        echo ""
        echo "   Run this command to display it:"
        echo "   cat $private_key_path_expanded"
    else
        echo "   Value: <your OCI private key>"
        echo "   Copy the entire .pem file content"
    fi
    echo ""
fi

echo "================================================"
echo "Next Steps:"
echo "================================================"
echo ""
echo "1. Verify all secrets are set in GitHub"
echo "2. Push your code to GitHub"
echo "3. GitHub Actions will automatically run"
echo "4. Check the Actions tab to monitor progress"
echo ""
echo -e "${YELLOW}Security Reminder:${NC}"
echo "  - Never commit terraform.tfvars to git"
echo "  - Never share your private keys"
echo "  - Rotate API keys regularly"
echo ""
