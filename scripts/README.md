# Helper Scripts

This directory contains helper scripts to simplify setup and configuration.

## Available Scripts

### 1. setup-oci-config.sh

Interactive script to generate `terraform.tfvars` from your OCI credentials.

**Usage:**
```bash
./scripts/setup-oci-config.sh
```

**What it does:**
- Prompts for OCI credentials (tenancy OCID, user OCID, fingerprint, etc.)
- Asks for instance configuration preferences
- Generates a complete `terraform.tfvars` file
- Validates SSH public key exists

**When to use:**
- First-time setup
- Creating a new configuration
- When you want an interactive setup experience

### 2. setup-github-secrets.sh

Helper script for configuring GitHub repository secrets for CI/CD.

**Usage:**
```bash
./scripts/setup-github-secrets.sh
```

**What it does:**
- Reads configuration from `terraform.tfvars`
- If GitHub CLI (`gh`) is installed and authenticated:
  - Automatically sets all required secrets
- Otherwise:
  - Displays manual setup instructions with values to copy

**When to use:**
- After creating `terraform.tfvars`
- Before pushing code to GitHub
- When setting up CI/CD for the first time

**Prerequisites:**
- (Optional) [GitHub CLI](https://cli.github.com/) for automatic setup
- `terraform.tfvars` file exists

## Prerequisites

All scripts require:
- Bash shell
- OCI credentials and API keys
- SSH key pair

## Installation

Scripts are already executable. If needed, make them executable:

```bash
chmod +x scripts/*.sh
```

## Examples

### Complete Setup Workflow

```bash
# 1. Generate OCI configuration
./scripts/setup-oci-config.sh

# 2. Review the generated file
cat terraform.tfvars

# 3. Test locally
tofu init
tofu plan

# 4. Set up GitHub secrets
./scripts/setup-github-secrets.sh

# 5. Push to GitHub
git add .
git commit -m "Initial configuration"
git push
```

### Quick Setup with GitHub CLI

If you have GitHub CLI installed and authenticated:

```bash
# One command to set all secrets
./scripts/setup-github-secrets.sh
# Choose "yes" when prompted for automatic setup
```

## Security Notes

These scripts handle sensitive information:

- **Never commit `terraform.tfvars`** - It's in `.gitignore` by default
- Scripts read but don't store credentials
- Private keys are only used to set GitHub secrets
- All secrets are set securely using GitHub CLI or manual copy-paste

## Troubleshooting

### "Permission denied" error

Make scripts executable:
```bash
chmod +x scripts/setup-oci-config.sh
chmod +x scripts/setup-github-secrets.sh
```

### SSH key not found

Generate an SSH key first:
```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

### GitHub CLI authentication failed

Authenticate with GitHub:
```bash
gh auth login
```

### terraform.tfvars not found (setup-github-secrets.sh)

Run the OCI config setup first:
```bash
./scripts/setup-oci-config.sh
```

## Contributing

To add new helper scripts:

1. Create script in this directory
2. Make it executable: `chmod +x scripts/your-script.sh`
3. Add documentation to this README
4. Test thoroughly before committing

## Additional Resources

- [OCI API Key Setup](https://docs.oracle.com/en-us/iaas/Content/API/Concepts/apisigningkey.htm)
- [GitHub Secrets Documentation](https://docs.github.com/en/actions/security-guides/encrypted-secrets)
- [GitHub CLI Documentation](https://cli.github.com/manual/)
