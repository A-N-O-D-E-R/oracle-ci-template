# Detailed Setup Guide

This guide provides step-by-step instructions for setting up and using the OCI Always Free Tier CI/CD template.

## Table of Contents

1. [OCI Account Setup](#oci-account-setup)
2. [Generate OCI API Keys](#generate-oci-api-keys)
3. [Find Your OCIDs](#find-your-ocids)
4. [Generate SSH Keys](#generate-ssh-keys)
5. [Local Development Setup](#local-development-setup)
6. [GitHub Repository Setup](#github-repository-setup)
7. [First Deployment](#first-deployment)
8. [Accessing Your Instance](#accessing-your-instance)

## OCI Account Setup

### Step 1: Create OCI Account

1. Visit https://www.oracle.com/cloud/free/
2. Click "Start for free"
3. Fill in your information:
   - Email address
   - Country/Territory
   - Name
4. Verify your email
5. Complete account setup (no credit card required for Always Free)

### Step 2: Sign In to OCI Console

1. Go to https://cloud.oracle.com/
2. Enter your Cloud Account Name (tenant name)
3. Click "Next"
4. Sign in with your credentials

## Generate OCI API Keys

### Using OCI Console (Recommended)

1. Sign in to OCI Console
2. Click on your **profile icon** (top right) → **User Settings**
3. Under **Resources** (left sidebar), click **API Keys**
4. Click **Add API Key**
5. Select **Generate API Key Pair**
6. Click **Download Private Key** (save as `oci_api_key.pem`)
7. Click **Download Public Key** (optional, for reference)
8. Click **Add**

9. **Copy the Configuration File Preview**:
   ```ini
   [DEFAULT]
   user=ocid1.user.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
   fingerprint=aa:bb:cc:dd:ee:ff:00:11:22:33:44:55:66:77:88:99
   tenancy=ocid1.tenancy.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
   region=us-ashburn-1
   key_file=<path to your private keyfile> # TODO
   ```

   You'll need these values for configuration.

### Store Private Key Securely

Move the private key to a secure location:

```bash
# Create OCI config directory
mkdir -p ~/.oci

# Move and secure the private key
mv ~/Downloads/oci_api_key.pem ~/.oci/
chmod 600 ~/.oci/oci_api_key.pem
```

## Find Your OCIDs

### Tenancy OCID

1. In OCI Console, click **Profile Icon** → **Tenancy: <your-tenancy-name>**
2. Copy the **OCID** field
3. Should look like: `ocid1.tenancy.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX`

### User OCID

1. Click **Profile Icon** → **User Settings**
2. Copy the **OCID** field
3. Should look like: `ocid1.user.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX`

### Compartment OCID

For root compartment (recommended for beginners):
- Use your **Tenancy OCID** as the compartment OCID

For a specific compartment:
1. Navigate to **Identity & Security** → **Compartments**
2. Click on your compartment
3. Copy the **OCID** field

### Region Identifier

Common regions:
- US East (Ashburn): `us-ashburn-1`
- US West (Phoenix): `us-phoenix-1`
- UK South (London): `uk-london-1`
- Germany Central (Frankfurt): `eu-frankfurt-1`
- Japan East (Tokyo): `ap-tokyo-1`

Full list: https://docs.oracle.com/en-us/iaas/Content/General/Concepts/regions.htm

## Generate SSH Keys

### Linux/macOS

```bash
# Generate SSH key pair
ssh-keygen -t rsa -b 4096 -f ~/.ssh/oci_instance_key -C "oci-instance"

# View public key (you'll need this)
cat ~/.ssh/oci_instance_key.pub
```

### Windows (PowerShell)

```powershell
# Generate SSH key pair
ssh-keygen -t rsa -b 4096 -f $env:USERPROFILE\.ssh\oci_instance_key -C "oci-instance"

# View public key
Get-Content $env:USERPROFILE\.ssh\oci_instance_key.pub
```

Copy the entire public key output (starts with `ssh-rsa`).

## Local Development Setup

### Install OpenTofu

#### Linux

```bash
# Download and install
curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh -o install-opentofu.sh
chmod +x install-opentofu.sh
./install-opentofu.sh --install-method standalone
rm install-opentofu.sh

# Verify installation
tofu --version
```

#### macOS

```bash
# Using Homebrew
brew install opentofu

# Verify installation
tofu --version
```

#### Windows

Download from https://opentofu.org/docs/intro/install/ and follow instructions.

### Configure Your Project

1. Clone your repository:
   ```bash
   git clone <your-repo-url>
   cd OracleCITemplate
   ```

2. Copy example variables:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. Edit `terraform.tfvars`:
   ```bash
   # Use your preferred editor
   nano terraform.tfvars
   # or
   vim terraform.tfvars
   # or
   code terraform.tfvars
   ```

4. Fill in your values:
   ```hcl
   # From OCI API Key configuration
   tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
   user_ocid        = "ocid1.user.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
   fingerprint      = "aa:bb:cc:dd:ee:ff:00:11:22:33:44:55:66:77:88:99"
   private_key_path = "/home/youruser/.oci/oci_api_key.pem"
   region           = "us-ashburn-1"

   # Your compartment (or use tenancy OCID)
   compartment_ocid = "ocid1.compartment.oc1..aaaaaaaXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"

   # Your SSH public key (from earlier step)
   ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQ... oci-instance"
   ```

5. Initialize OpenTofu:
   ```bash
   tofu init
   ```

6. Validate configuration:
   ```bash
   tofu validate
   ```

7. Preview changes:
   ```bash
   tofu plan
   ```

8. Apply infrastructure:
   ```bash
   tofu apply
   ```

   Type `yes` when prompted.

## GitHub Repository Setup

### 1. Push Code to GitHub

```bash
# Initialize git (if not already done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: OCI Always Free Tier template"

# Add remote (replace with your repo URL)
git remote add origin https://github.com/yourusername/OracleCITemplate.git

# Push
git push -u origin main
```

### 2. Configure GitHub Secrets

1. Go to your repository on GitHub
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret** for each of the following:

#### Required Secrets

| Secret Name | Value | Where to Find |
|------------|-------|---------------|
| `OCI_TENANCY_OCID` | Your tenancy OCID | Profile → Tenancy → OCID |
| `OCI_USER_OCID` | Your user OCID | Profile → User Settings → OCID |
| `OCI_FINGERPRINT` | API key fingerprint | From API key config file |
| `OCI_PRIVATE_KEY` | Private key content | Content of `oci_api_key.pem` file |
| `OCI_REGION` | Your region | e.g., `us-ashburn-1` |
| `OCI_COMPARTMENT_OCID` | Compartment OCID | Identity → Compartments → OCID |
| `SSH_PUBLIC_KEY` | SSH public key | Content of your `.pub` file |

#### How to Add Private Key Secret

```bash
# Display private key content
cat ~/.oci/oci_api_key.pem
```

Copy the **entire output** including:
- `-----BEGIN RSA PRIVATE KEY-----`
- All the key content
- `-----END RSA PRIVATE KEY-----`

Paste into `OCI_PRIVATE_KEY` secret.

### 3. Enable GitHub Actions

1. Go to **Actions** tab in your repository
2. Click **I understand my workflows, go ahead and enable them**
3. Workflows will now run automatically

### 4. (Optional) Set Up Environment Protection

1. Go to **Settings** → **Environments**
2. Click **New environment**
3. Name it `production`
4. Under **Deployment protection rules**:
   - Check **Required reviewers**
   - Add reviewers (yourself or team members)
5. Under **Deployment branches**:
   - Select **Selected branches**
   - Add `main` branch
6. Click **Save protection rules**

This ensures deployments to production require manual approval.

## First Deployment

### Using GitHub Actions

1. Make a small change (e.g., edit README.md)
2. Commit and push:
   ```bash
   git add .
   git commit -m "Test deployment"
   git push
   ```

3. Go to **Actions** tab on GitHub
4. Watch the workflow run
5. If you set up environment protection, approve the deployment
6. Once complete, check **Actions** → **Latest Run** → **Apply** → **Terraform Output**

### Monitor Progress

- **Validation**: Code formatting and validation
- **Plan**: Preview of changes
- **Apply**: Actual deployment (only on main branch)

### View Outputs

After successful deployment:

1. Go to latest workflow run
2. Click **Apply** job
3. Scroll to **Terraform Output** step
4. You'll see:
   - Instance public IP
   - Instance OCID
   - VCN information
   - SSH connection command

## Accessing Your Instance

### Get Instance IP

From Terraform outputs:
```bash
tofu output instance_public_ip
```

Or from GitHub Actions:
- Latest workflow run → Apply → Terraform Output

### Connect via SSH

```bash
# Replace with your instance IP and private key path
ssh -i ~/.ssh/oci_instance_key opc@<instance-public-ip>
```

Example:
```bash
ssh -i ~/.ssh/oci_instance_key opc@132.145.123.45
```

### First Login

On first login:
1. You'll be connected as user `opc`
2. Update the system:
   ```bash
   sudo yum update -y
   ```

3. Install desired software:
   ```bash
   sudo yum install -y git docker
   ```

4. Configure services as needed

### Opening Firewall Ports

OCI uses two levels of firewalls:

#### 1. Security List (Terraform)

Already configured for SSH (22), HTTP (80), HTTPS (443).

To add more ports, edit `main.tf`:
```hcl
ingress_security_rules {
  protocol    = "6"
  source      = "0.0.0.0/0"
  stateless   = false
  description = "Custom application"

  tcp_options {
    min = 8080
    max = 8080
  }
}
```

#### 2. OS Firewall (on instance)

```bash
# For Oracle Linux 8 (firewalld)
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload

# For Oracle Linux 7 (iptables)
sudo iptables -I INPUT -p tcp --dport 8080 -j ACCEPT
sudo service iptables save
```

## Troubleshooting

### "Invalid credentials" Error

**Problem**: Authentication fails

**Solution**:
1. Verify all OCIDs are correct
2. Check fingerprint matches your API key
3. Ensure private key file path is correct
4. Verify private key has correct permissions (600)

### "Quota exceeded" Error

**Problem**: Exceeded Always Free limits

**Solution**:
1. Check OCI Console → Governance → Limits, Quotas and Usage
2. Delete unused resources
3. Ensure you're using Always Free shapes
4. Try a different region

### Cannot Connect via SSH

**Problem**: SSH connection refused or times out

**Solution**:
1. Verify instance is running (OCI Console)
2. Check Security List allows port 22
3. Verify you're using correct private key
4. Check instance has public IP
5. Wait 2-3 minutes after instance creation

### GitHub Actions Workflow Fails

**Problem**: Workflow fails with errors

**Solution**:
1. Check all secrets are set correctly
2. Verify private key includes header/footer
3. Review workflow logs for specific errors
4. Ensure compartment OCID is correct

### "Resource not found" Error

**Problem**: Terraform can't find resources

**Solution**:
1. Run `tofu init` again
2. Verify compartment access
3. Check region is correct
4. Ensure API key is active

## Next Steps

1. **Customize Infrastructure**: Modify OpenTofu files for your needs
2. **Deploy Applications**: Install and configure software on your instance
3. **Set Up Monitoring**: Configure OCI monitoring and notifications
4. **Backup Strategy**: Set up boot volume backups
5. **Security Hardening**: Implement additional security measures

## Useful Commands

```bash
# Show all outputs
tofu output

# Show specific output
tofu output instance_public_ip

# View current state
tofu show

# Format code
tofu fmt -recursive

# Validate configuration
tofu validate

# Refresh state
tofu refresh

# Destroy everything
tofu destroy
```

## Additional Resources

- [OCI Documentation](https://docs.oracle.com/en-us/iaas/Content/home.htm)
- [OpenTofu Documentation](https://opentofu.org/docs/)
- [OCI Terraform Provider Docs](https://registry.terraform.io/providers/oracle/oci/latest/docs)
- [OCI Always Free Services](https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier.htm)

## Getting Help

If you encounter issues:

1. Check this guide's troubleshooting section
2. Review OCI documentation
3. Check GitHub Issues in this repository
4. Ask in OCI community forums
5. Contact OCI support (for account/service issues)
