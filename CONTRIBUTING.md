# Contributing to OCI Always Free Tier Template

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## How to Contribute

### Reporting Issues

If you find a bug or have a suggestion:

1. Check if the issue already exists in [GitHub Issues](../../issues)
2. If not, create a new issue with:
   - Clear title and description
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior
   - Your environment details (OS, OpenTofu version, OCI region)
   - Relevant logs or error messages

### Submitting Changes

1. **Fork the repository**
   ```bash
   # Click "Fork" on GitHub
   ```

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR-USERNAME/OracleCITemplate.git
   cd OracleCITemplate
   ```

3. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

4. **Make your changes**
   - Follow existing code style
   - Update documentation if needed
   - Test your changes thoroughly

5. **Format your code**
   ```bash
   tofu fmt -recursive
   ```

6. **Validate**
   ```bash
   tofu validate
   ```

7. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add feature: description of your changes"
   ```

8. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

9. **Create a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your fork and branch
   - Describe your changes
   - Link any related issues

## Code Style

### OpenTofu/Terraform

- Use 2 spaces for indentation
- Run `tofu fmt -recursive` before committing
- Use meaningful resource names
- Add comments for complex logic
- Follow [Terraform best practices](https://www.terraform-best-practices.com/)

Example:
```hcl
# Good
resource "oci_core_vcn" "main" {
  compartment_id = var.compartment_ocid
  cidr_blocks    = [var.vcn_cidr_block]
  display_name   = var.vcn_display_name
  dns_label      = "mainvcn"
}

# Not recommended
resource "oci_core_vcn" "vcn1" {
  compartment_id=var.compartment_ocid
  cidr_blocks=[var.vcn_cidr_block]
  display_name=var.vcn_display_name
}
```

### Documentation

- Use clear, concise language
- Include code examples
- Update README.md if adding features
- Use proper Markdown formatting

## Testing

Before submitting a PR:

1. **Validate syntax**
   ```bash
   tofu validate
   ```

2. **Test locally**
   ```bash
   tofu plan
   ```

3. **Ensure workflows pass**
   - GitHub Actions must pass all checks
   - Review any warnings or errors

4. **Test on OCI Always Free Tier**
   - If possible, test on actual OCI infrastructure
   - Verify it stays within Always Free limits

## What to Contribute

We welcome contributions in these areas:

### Features
- Additional OCI resources (within Always Free limits)
- Enhanced GitHub Actions workflows
- Improved error handling
- Better documentation

### Improvements
- Performance optimizations
- Security enhancements
- Code refactoring
- Better variable validation

### Documentation
- Setup guides
- Troubleshooting tips
- Use case examples
- Video tutorials

### Bug Fixes
- Fix broken functionality
- Resolve GitHub Actions issues
- Correct documentation errors

## Pull Request Guidelines

### PR Title

Use clear, descriptive titles:
- `feat: Add Object Storage bucket configuration`
- `fix: Correct Security List ICMP rules`
- `docs: Update SETUP_GUIDE.md with Windows instructions`
- `refactor: Simplify VCN configuration`

### PR Description

Include:
1. **What**: What changes are being made
2. **Why**: Why these changes are needed
3. **How**: How the changes work
4. **Testing**: How you tested the changes
5. **Related Issues**: Link to any related issues

Example:
```markdown
## What
Adds support for Oracle Autonomous Database configuration

## Why
Users requested ability to deploy Always Free Autonomous Database

## How
- Added new variables for ADB configuration
- Created conditional resource in main.tf
- Updated documentation

## Testing
- Tested locally with `tofu plan`
- Deployed to OCI and verified ADB creation
- Confirmed within Always Free limits

## Related Issues
Closes #42
```

### Review Process

1. Maintainers will review your PR
2. Address any requested changes
3. Once approved, PR will be merged
4. Your contribution will be acknowledged

## Code of Conduct

### Our Standards

- Be respectful and inclusive
- Welcome newcomers
- Accept constructive criticism
- Focus on what's best for the community
- Show empathy towards others

### Unacceptable Behavior

- Harassment or discrimination
- Trolling or insulting comments
- Personal or political attacks
- Publishing others' private information
- Other conduct inappropriate in a professional setting

## Recognition

Contributors will be:
- Listed in repository contributors
- Mentioned in release notes (for significant contributions)
- Thanked in the community

## Questions?

- Open a [GitHub Issue](../../issues) for questions
- Check existing documentation
- Review closed PRs for examples

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to making this project better!
