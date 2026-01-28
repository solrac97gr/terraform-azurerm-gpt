# Contributing to Azure OpenAI Terraform Module

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/terraform-azurerm-gpt.git`
3. Create a feature branch: `git checkout -b feature/your-feature-name`
4. Make your changes
5. Test your changes
6. Submit a pull request

## Development Requirements

- Terraform >= 1.5.0
- Azure CLI (for testing)
- An Azure subscription (for testing)

## Code Standards

### Terraform Formatting
Always format your code before committing:
```bash
terraform fmt -recursive
```

### Validation
Ensure your code is valid:
```bash
terraform init
terraform validate
```

### Documentation
- Update README.md if adding new features
- Add examples for new functionality
- Update CHANGELOG.md following [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
- Add inline comments for complex logic

## Pull Request Process

1. Update documentation for any new features
2. Add or update examples if needed
3. Ensure terraform fmt and validate pass
4. Update CHANGELOG.md with your changes
5. Reference any related issues in your PR description
6. Wait for review and address any feedback

## Testing

Before submitting a PR, test your changes:

```bash
# Initialize
terraform init

# Validate
terraform validate

# Plan (requires Azure credentials)
terraform plan

# Apply to test environment (optional)
terraform apply
```

## Commit Messages

Use clear, descriptive commit messages:
- `feat: add support for X`
- `fix: resolve issue with Y`
- `docs: update README with Z`
- `chore: update dependencies`

## Code Review

All submissions require review. We use GitHub pull requests for this purpose.

## Questions?

Feel free to open an issue for:
- Bug reports
- Feature requests
- Questions about usage
- General discussion

Thank you for contributing!
