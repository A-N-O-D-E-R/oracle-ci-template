# Configuration Examples

This directory contains example configurations for different use cases with OCI Always Free Tier.

## Available Examples

### 1. ARM Instance (`arm-instance.tfvars`)

Maximum Always Free ARM-based compute instance.

**Resources:**
- VM.Standard.A1.Flex (ARM)
- 4 OCPUs
- 24 GB RAM
- VCN with public subnet

**Best for:**
- Maximum compute power
- ARM-native applications
- Docker/container workloads
- Development environments

**Usage:**
```bash
cp examples/arm-instance.tfvars terraform.tfvars
# Edit with your credentials
tofu plan
tofu apply
```

### 2. AMD with Database (`amd-with-database.tfvars`)

AMD instance plus Autonomous Database.

**Resources:**
- VM.Standard.E2.1.Micro (AMD)
- 1 OCPU, 1 GB RAM
- Autonomous Database (ATP)
- 1 OCPU DB, 20 GB storage

**Best for:**
- Web applications with database
- API servers
- Small production workloads
- Learning database operations

**Usage:**
```bash
cp examples/amd-with-database.tfvars terraform.tfvars
# Edit with your credentials and set adb_admin_password
tofu plan
tofu apply
```

## Modifying Examples

All examples require you to fill in:

1. **OCI Credentials:**
   - `tenancy_ocid`
   - `user_ocid`
   - `fingerprint`
   - `private_key_path`
   - `compartment_ocid`

2. **SSH Key:**
   - `ssh_public_key`

3. **Database Password** (if using database):
   - `adb_admin_password`

## Creating Custom Configurations

You can mix and match configurations:

### Example: ARM Instance + Database

```hcl
# Use ARM shape
instance_shape                      = "VM.Standard.A1.Flex"
instance_shape_config_ocpus         = 2
instance_shape_config_memory_in_gbs = 12

# Add database
create_adb = true
adb_display_name = "mydb"
adb_db_name = "appdb"
adb_admin_password = "YourPassword123!"
```

### Example: Multiple AMD Instances

Create separate directories for each instance or use Terraform workspaces:

```bash
# Instance 1
mkdir -p environments/instance1
cp main.tf variables.tf outputs.tf provider.tf environments/instance1/
cd environments/instance1
# Create terraform.tfvars with instance_display_name = "instance-1"
tofu init
tofu apply

# Instance 2
mkdir -p environments/instance2
cp main.tf variables.tf outputs.tf provider.tf environments/instance2/
cd environments/instance2
# Create terraform.tfvars with instance_display_name = "instance-2"
tofu init
tofu apply
```

## Always Free Limits Reminder

**Compute:**
- 2x VM.Standard.E2.1.Micro (AMD) instances
- OR 4 OCPUs + 24GB RAM across all A1.Flex (ARM) instances

**Database:**
- 2x Autonomous Databases (20 GB each)

**Note:** You cannot exceed these limits. Choose your configuration based on your needs.

## Regional Considerations

Some regions have limited Always Free availability for ARM instances. If ARM instances are unavailable:

1. Try different regions (us-ashburn-1, us-phoenix-1, etc.)
2. Use AMD instances instead
3. Check [OCI Always Free Resources](https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm)

## Additional Customizations

### Custom Ports

Edit `main.tf` security list rules:

```hcl
ingress_security_rules {
  protocol    = "6"  # TCP
  source      = "0.0.0.0/0"
  stateless   = false
  description = "Custom application port"

  tcp_options {
    min = 8080
    max = 8080
  }
}
```

### Multiple Subnets

Add to `main.tf`:

```hcl
resource "oci_core_subnet" "private_subnet" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.vcn.id
  cidr_block                 = "10.0.2.0/24"
  display_name               = "${var.vcn_display_name}-private-subnet"
  dns_label                  = "privatesubnet"
  prohibit_public_ip_on_vnic = true
  route_table_id             = oci_core_route_table.public_route_table.id
  security_list_ids          = [oci_core_security_list.public_security_list.id]
}
```

### Different OS

Change in your tfvars:

```hcl
# Ubuntu
instance_os         = "Canonical Ubuntu"
instance_os_version = "22.04"

# CentOS Stream
instance_os         = "CentOS Stream"
instance_os_version = "9"
```

## Testing Examples

Before applying:

1. **Validate:**
   ```bash
   tofu validate
   ```

2. **Check plan:**
   ```bash
   tofu plan
   ```

3. **Review costs:**
   - All examples use Always Free resources
   - No charges if staying within limits
   - Monitor usage in OCI Console

## Need Help?

- Review main [README.md](../README.md)
- Check [SETUP_GUIDE.md](../SETUP_GUIDE.md)
- Open an [issue](../../issues) on GitHub
