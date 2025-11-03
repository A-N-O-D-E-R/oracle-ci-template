# Oracle Cloud Infrastructure - Always Free Tier Template

This repository provides a complete CI/CD template for deploying infrastructure to Oracle Cloud Infrastructure (OCI) Always Free Tier using OpenTofu (Terraform alternative) and GitHub Actions.

## Features

- **Infrastructure as Code**: All infrastructure defined using OpenTofu
- **Automated CI/CD**: GitHub Actions workflows for validation, planning, and deployment
- **Always Free Tier**: Optimized for OCI's Always Free resources
- **Modular Design**: Easy to customize and extend
- **Security Best Practices**: Secure credential management using GitHub Secrets

## What's Included

### Infrastructure Resources

This template deploys the following OCI resources (all within Always Free limits):

1. **Virtual Cloud Network (VCN)**
   - VCN with customizable CIDR block
   - Internet Gateway
   - Route Table
   - Security List (SSH, HTTP, HTTPS, ICMP)
   - Public Subnet

2. **Compute Instance**
   - Choice of shapes:
     - `VM.Standard.E2.1.Micro` (AMD) - 1 OCPU, 1GB RAM - 2 instances free
     - `VM.Standard.A1.Flex` (ARM) - Up to 4 OCPUs, 24GB RAM total - shared across all A1 instances
   - Oracle Linux 8 (configurable)
   - Public IP address
   - SSH access

3. **Autonomous Database (Optional)**
   - Always Free Autonomous Transaction Processing (ATP) or Autonomous Data Warehouse (ADW)
   - 1 OCPU, 20 GB storage
   - Up to 2 databases free

### CI/CD Workflows

1. **Validation & Planning** (`terraform.yml`)
   - Runs on pull requests and main branch pushes
   - Validates OpenTofu code
   - Creates execution plans
   - Posts plan results as PR comments

2. **Apply** (`terraform.yml`)
   - Runs on main branch pushes
   - Applies infrastructure changes
   - Requires production environment approval (optional)

3. **Destroy** (`terraform-destroy.yml`)
   - Manual workflow for destroying infrastructure
   - Requires confirmation input

## Prerequisites

### 1. Oracle Cloud Account

- Sign up for OCI Always Free Tier: https://www.oracle.com/cloud/free/
- No credit card required for Always Free resources

### 2. OCI API Key Setup

1. Log into OCI Console
2. Click on your profile icon → User Settings
3. Under **Resources**, click **API Keys**
4. Click **Add API Key**
5. Download the private key (`.pem` file)
6. Copy the configuration file content shown

### 3. Required Tools (for local development)

- [OpenTofu](https://opentofu.org/docs/intro/install/) >= 1.6.0
- [OCI CLI](https://docs.oracle.com/en-us/iaas/Content/API/SDKDocs/cliinstall.htm) (optional)
- Git

## Quick Start

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd OracleCITemplate
```

### 2. Configure Variables

Copy the example tfvars file and fill in your values:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your OCI credentials:

```hcl
tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaa..."
user_ocid        = "ocid1.user.oc1..aaaaaaa..."
fingerprint      = "aa:bb:cc:dd:ee:ff:00:11:22:33:44:55:66:77:88:99"
private_key_path = "~/.oci/oci_api_key.pem"
region           = "us-ashburn-1"
compartment_ocid = "ocid1.compartment.oc1..aaaaaaa..."
ssh_public_key   = "ssh-rsa AAAAB3NzaC1yc2..."
```

### 3. Local Deployment

Initialize OpenTofu:

```bash
tofu init
```

Validate configuration:

```bash
tofu validate
```

Plan infrastructure:

```bash
tofu plan
```

Apply infrastructure:

```bash
tofu apply
```

### 4. GitHub Actions Setup

#### Configure GitHub Secrets

Go to your repository → Settings → Secrets and variables → Actions, and add the following secrets:

| Secret Name | Description | Example |
|------------|-------------|---------|
| `OCI_TENANCY_OCID` | Your OCI tenancy OCID | `ocid1.tenancy.oc1..aaaaaaa...` |
| `OCI_USER_OCID` | Your OCI user OCID | `ocid1.user.oc1..aaaaaaa...` |
| `OCI_FINGERPRINT` | API key fingerprint | `aa:bb:cc:dd:ee:ff:00:11:22:33:44:55:66:77:88:99` |
| `OCI_PRIVATE_KEY` | Private key content (entire .pem file) | `-----BEGIN RSA PRIVATE KEY-----\n...` |
| `OCI_REGION` | OCI region | `us-ashburn-1` |
| `OCI_COMPARTMENT_OCID` | Compartment OCID | `ocid1.compartment.oc1..aaaaaaa...` |
| `SSH_PUBLIC_KEY` | SSH public key for instance access | `ssh-rsa AAAAB3NzaC1yc2...` |

#### Enable GitHub Actions

1. Go to repository → Actions
2. Enable workflows if prompted
3. Workflows will run automatically on push/PR

#### Optional: Enable Environment Protection

1. Go to Settings → Environments
2. Create a `production` environment
3. Add required reviewers for deployment approval
4. Configure deployment branches (main only)

## Usage

### Deploying Changes

1. Create a feature branch:
   ```bash
   git checkout -b feature/my-changes
   ```

2. Make your changes to OpenTofu files

3. Commit and push:
   ```bash
   git add .
   git commit -m "Description of changes"
   git push origin feature/my-changes
   ```

4. Create a Pull Request
   - GitHub Actions will automatically validate and plan
   - Review the plan in the PR comments

5. Merge to main
   - Infrastructure changes will be automatically applied

### Destroying Infrastructure

To destroy all infrastructure:

1. Go to Actions → OpenTofu Destroy
2. Click "Run workflow"
3. Type "destroy" in the confirmation field
4. Click "Run workflow"

**⚠️ Warning**: This will destroy all resources created by this template.

## Customization

### Change Instance Shape

Edit `terraform.tfvars`:

```hcl
# For E2.1.Micro (AMD)
instance_shape = "VM.Standard.E2.1.Micro"

# For A1.Flex (ARM) - more resources available
instance_shape = "VM.Standard.A1.Flex"
instance_shape_config_ocpus = 2
instance_shape_config_memory_in_gbs = 12
```

### Enable Autonomous Database

Edit `terraform.tfvars`:

```hcl
create_adb = true
adb_display_name = "my-database"
adb_db_name = "mydb"
adb_admin_password = "SecurePassword123!"
```

### Modify Network Configuration

Edit `terraform.tfvars`:

```hcl
vcn_cidr_block = "10.0.0.0/16"
subnet_cidr_block = "10.0.1.0/24"
```

### Add Security List Rules

Edit `main.tf` and add rules to the `oci_core_security_list` resource:

```hcl
ingress_security_rules {
  protocol    = "6"  # TCP
  source      = "0.0.0.0/0"
  stateless   = false
  description = "Custom port"

  tcp_options {
    min = 8080
    max = 8080
  }
}
```

## OCI Always Free Tier Limits

### Compute
- 2x AMD-based Compute VMs (VM.Standard.E2.1.Micro)
- 4x Arm-based Ampere A1 cores and 24 GB memory (VM.Standard.A1.Flex)

### Storage
- 2x Block Volumes (200 GB total)
- 10 GB Object Storage
- 10 GB Archive Storage

### Database
- 2x Autonomous Databases (Autonomous Data Warehouse and Autonomous Transaction Processing)
- 1 OCPU and 20 GB storage each

### Networking
- 1x VCN
- 1x Dynamic Routing Gateway (DRG)
- 1x Load Balancer (10 Mbps)

### Others
- Outbound Data Transfer: 10 TB per month
- 500 million ingress events, 1 million egress events (Notifications)

Learn more: https://www.oracle.com/cloud/free/

## Project Structure

```
.
├── .github/
│   └── workflows/
│       ├── terraform.yml          # Main CI/CD workflow
│       └── terraform-destroy.yml  # Destroy workflow
├── main.tf                        # Main infrastructure code
├── variables.tf                   # Variable definitions
├── outputs.tf                     # Output definitions
├── provider.tf                    # Provider configuration
├── terraform.tfvars.example       # Example variables file
├── .gitignore                     # Git ignore rules
└── README.md                      # This file
```

## Troubleshooting

### Authentication Issues

If you get authentication errors:

1. Verify your OCI credentials in `terraform.tfvars`
2. Ensure your API key is active in OCI Console
3. Check that the private key file exists and has correct permissions (600)

### Quota Exceeded

If you hit quota limits:

1. Check your existing resources in OCI Console
2. Delete unused resources
3. Ensure you're within Always Free limits
4. Try a different region

### GitHub Actions Failures

1. Verify all secrets are correctly set
2. Check that private key includes header/footer lines
3. Ensure compartment OCID is correct
4. Review workflow logs for specific errors

## Security Best Practices

1. **Never commit sensitive data**
   - Use `.gitignore` to exclude `.tfvars` files
   - Store credentials in GitHub Secrets

2. **Limit Security List rules**
   - Only open necessary ports
   - Use specific source IPs when possible

3. **Rotate API keys regularly**
   - Generate new keys every 90 days
   - Update GitHub Secrets accordingly

4. **Use SSH key authentication**
   - Never use password authentication
   - Protect private keys

5. **Enable MFA**
   - Enable multi-factor authentication on OCI account
   - Enable on GitHub account

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is provided as-is under the MIT License. See LICENSE file for details.

## Resources

- [OpenTofu Documentation](https://opentofu.org/docs/)
- [OCI Terraform Provider](https://registry.terraform.io/providers/oracle/oci/latest/docs)
- [OCI Documentation](https://docs.oracle.com/en-us/iaas/Content/home.htm)
- [OCI Always Free](https://www.oracle.com/cloud/free/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)

## Support

For issues or questions:
- Open an issue in this repository
- Check OCI documentation
- Visit OCI community forums

---

**Note**: This template is designed for the OCI Always Free Tier. Some resources may incur charges if you exceed free tier limits or use non-free resources.
