# Design Document: Terraform Module Template

## Overview

The Terraform Module Template provides a standardized structure for creating reusable AWS service modules across an organization. This design focuses on creating a template repository structure that can be cloned and customized for any AWS service, ensuring consistency in documentation, examples, and contribution guidelines.

The template is not executable Terraform code itself, but rather a blueprint that defines:
- Required files and their content structure
- Documentation standards and formats
- Example patterns for module usage
- Contribution workflows

This approach enables DevOps teams to maintain consistency across dozens or hundreds of AWS service modules while allowing flexibility for service-specific customization.

## Architecture

The template follows a flat repository structure with clear separation between:

1. **Core Module Files**: The actual Terraform module code (main.tf, variables.tf, outputs.tf)
2. **Documentation Files**: README.md, CHANGELOG.md, CONTRIBUTING.md
3. **Example Files**: Demonstration of module usage in an examples/ directory
4. **Metadata Files**: Version control and licensing information

### Directory Structure

```
terraform-aws-{service}/
├── README.md                 # Comprehensive module documentation
├── CHANGELOG.md              # Version history and changes
├── CONTRIBUTING.md           # Contribution guidelines
├── LICENSE                   # License information
├── .gitignore               # Git ignore patterns
├── main.tf                  # Main module resources
├── variables.tf             # Input variable definitions
├── outputs.tf               # Output value definitions
├── versions.tf              # Terraform and provider version constraints
└── examples/
    └── basic/
        ├── main.tf          # Example usage of the module
        ├── variables.tf     # Example variables
        ├── outputs.tf       # Example outputs
        └── terraform.tfvars # Example variable values
```

## Components and Interfaces

### 1. README Generator Component

**Purpose**: Generate comprehensive README.md files following a standardized template.

**Structure**:
```
README.md
├── Title and Badges
├── Description
├── Usage Example
├── Module Structure
├── Inputs Table
├── Outputs Table
├── Examples
├── Requirements
├── Contributing
└── License
```

**Key Sections**:

- **Title and Badges**: Module name with optional status badges (version, license, etc.)
- **Description**: Clear explanation of what AWS service the module manages and its purpose
- **Usage Example**: Quick-start code snippet showing basic module usage
- **Module Structure**: Visual representation of the directory layout
- **Inputs Table**: Auto-generated or manually maintained table with columns:
  - Name
  - Description
  - Type
  - Default
  - Required (yes/no)
- **Outputs Table**: Table with columns:
  - Name
  - Description
- **Examples**: Links to example configurations in the examples/ directory
- **Requirements**: Terraform version, provider versions, and any prerequisites

### 2. CHANGELOG Component

**Purpose**: Maintain version history following Keep a Changelog format.

**Structure**:
```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - YYYY-MM-DD

### Added
- Initial release
- Feature description

### Changed
- Change description

### Deprecated
- Deprecation notice

### Removed
- Removal notice

### Fixed
- Bug fix description

### Security
- Security fix description
```

**Categories**:
- **Added**: New features
- **Changed**: Changes in existing functionality
- **Deprecated**: Soon-to-be removed features
- **Removed**: Removed features
- **Fixed**: Bug fixes
- **Security**: Security vulnerability fixes

### 3. Example Configuration Component

**Purpose**: Provide working examples that DevOps engineers can copy and customize.

**Example main.tf**:
```hcl
# Example: Basic usage of the terraform-aws-{service} module

module "{service}" {
  source = "../../"  # Points to the root module

  # Required variables
  name        = var.name
  environment = var.environment

  # Optional variables with custom values
  enable_feature = true
  
  tags = var.tags
}
```

**Example terraform.tfvars**:
```hcl
# Update these values for your deployment

# Required: Name of the resource
name = "my-resource-name"

# Required: Environment (dev, staging, prod)
environment = "dev"

# Optional: Additional tags
tags = {
  Project     = "MyProject"
  ManagedBy   = "Terraform"
  Owner       = "DevOps Team"
}
```

**Key Characteristics**:
- Uses relative source path to reference the module
- Includes comments explaining each variable
- Separates required and optional variables
- Provides realistic default values
- Shows common patterns (like tagging)

### 4. CONTRIBUTING Guidelines Component

**Purpose**: Standardize contribution process across all module repositories.

**Structure**:
```markdown
# Contributing to terraform-aws-{service}

## Getting Started

1. Fork the repository
2. Clone your fork
3. Create a feature branch
4. Make your changes
5. Test your changes
6. Submit a pull request

## Coding Standards

- Follow Terraform best practices
- Use meaningful variable and resource names
- Add descriptions to all variables and outputs
- Format code with `terraform fmt`
- Validate with `terraform validate`

## Testing

- Test examples in the examples/ directory
- Ensure backward compatibility
- Update documentation for any changes

## Pull Request Process

1. Update README.md with any new variables or outputs
2. Update CHANGELOG.md under [Unreleased]
3. Ensure all examples work
4. Request review from team members
```

### 5. Module Core Files

**variables.tf Structure**:
```hcl
variable "name" {
  description = "Name of the resource"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}
```

**outputs.tf Structure**:
```hcl
output "id" {
  description = "The ID of the created resource"
  value       = aws_resource.main.id
}

output "arn" {
  description = "The ARN of the created resource"
  value       = aws_resource.main.arn
}
```

**versions.tf Structure**:
```hcl
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}
```

## Data Models

### Template Configuration Model

The template itself can be represented as a configuration structure:

```
TemplateConfig {
  service_name: string           # AWS service name (e.g., "s3", "ec2", "rds")
  module_version: string         # Initial version (e.g., "1.0.0")
  terraform_version: string      # Minimum Terraform version
  aws_provider_version: string   # Minimum AWS provider version
  
  required_variables: [Variable]
  optional_variables: [Variable]
  outputs: [Output]
  
  examples: [Example]
}

Variable {
  name: string
  description: string
  type: string                   # Terraform type (string, number, bool, list, map, etc.)
  default: optional any
  required: boolean
  validation: optional ValidationRule
}

Output {
  name: string
  description: string
  sensitive: boolean
}

Example {
  name: string                   # Example name (e.g., "basic", "advanced")
  description: string
  files: [ExampleFile]
}

ExampleFile {
  filename: string               # e.g., "main.tf", "terraform.tfvars"
  content: string
}
```

### README Documentation Model

```
READMEStructure {
  title: string
  description: string
  usage_example: string          # Code snippet
  
  inputs_table: [InputRow]
  outputs_table: [OutputRow]
  
  requirements: Requirements
  examples_links: [string]
}

InputRow {
  name: string
  description: string
  type: string
  default: string
  required: string               # "yes" or "no"
}

OutputRow {
  name: string
  description: string
}

Requirements {
  terraform_version: string
  provider_versions: map[string]string
  prerequisites: [string]
}
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system—essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*


### Property 1: Required Files Existence

*For any* generated template structure, all required files (README.md, CHANGELOG.md, CONTRIBUTING.md, main.tf, variables.tf, outputs.tf, versions.tf, and examples/basic/main.tf, examples/basic/terraform.tfvars) SHALL exist in their designated locations.

**Validates: Requirements 1.1, 2.1, 3.1, 3.2, 3.3, 4.1, 5.2**

### Property 2: README Structure Consistency

*For any* two generated template structures, both README.md files SHALL contain the same section headers in the same order (Title, Description, Usage, Inputs, Outputs, Examples, Requirements, Contributing, License).

**Validates: Requirements 1.7, 5.1, 7.3**

### Property 3: README Service Documentation

*For any* generated template with a service name, the README.md SHALL contain a description section that references that service name.

**Validates: Requirements 1.2**

### Property 4: README Directory Structure Documentation

*For any* generated template, the README.md SHALL contain a section documenting the directory structure with visual representation.

**Validates: Requirements 1.3**

### Property 5: README Usage Examples

*For any* generated template, the README.md SHALL contain at least one code block demonstrating module usage.

**Validates: Requirements 1.6**

### Property 6: Variables Documentation Synchronization

*For any* generated template, every variable defined in variables.tf with a description SHALL have a corresponding entry in the README.md inputs table containing the variable name, description, type, default value, and required status.

**Validates: Requirements 1.4, 6.1, 6.3**

### Property 7: Outputs Documentation Synchronization

*For any* generated template, every output defined in outputs.tf with a description SHALL have a corresponding entry in the README.md outputs table containing the output name and description.

**Validates: Requirements 1.5, 6.2, 6.3**

### Property 8: Variable Descriptions Required

*For any* variable block in variables.tf, that variable SHALL include a description field with non-empty content.

**Validates: Requirements 6.1**

### Property 9: Output Descriptions Required

*For any* output block in outputs.tf, that output SHALL include a description field with non-empty content.

**Validates: Requirements 6.2**

### Property 10: CHANGELOG Format Compliance

*For any* generated template, the CHANGELOG.md SHALL contain the standard header referencing Keep a Changelog and Semantic Versioning, and SHALL include section headers for all change categories (Added, Changed, Deprecated, Removed, Fixed, Security).

**Validates: Requirements 2.2, 2.3, 2.4**

### Property 11: Example Terraform Syntax Validity

*For any* generated template, running `terraform validate` on the examples/basic directory SHALL succeed without syntax errors.

**Validates: Requirements 3.4**

### Property 12: Example Variable Comments

*For any* generated template, the examples/basic/terraform.tfvars file SHALL contain comment lines explaining variable purposes.

**Validates: Requirements 3.5**

### Property 13: CONTRIBUTING Required Sections

*For any* generated template, the CONTRIBUTING.md SHALL contain sections for: Getting Started, Coding Standards, Testing, and Pull Request Process.

**Validates: Requirements 4.2, 4.3, 4.4**

### Property 14: Example Code Separation

*For any* generated template, all files in the examples/ directory SHALL be separate from core module files (main.tf, variables.tf, outputs.tf at root), with examples referencing the root module via relative path.

**Validates: Requirements 5.3**

### Property 15: Structure Documentation

*For any* generated template, either README.md or CONTRIBUTING.md SHALL document where each type of file belongs in the directory structure.

**Validates: Requirements 5.4**

### Property 16: Service-Agnostic Placeholders

*For any* generated template, service-specific values SHALL use placeholder patterns (e.g., {service}, {resource_type}) that can be replaced, rather than hardcoded service names.

**Validates: Requirements 7.1, 7.2**

### Property 17: Semantic Versioning Format

*For any* version string in CHANGELOG.md, that version SHALL match the semantic versioning pattern (MAJOR.MINOR.PATCH).

**Validates: Requirements 7.4**

### Property 18: Example Variable Coverage

*For any* required variable in variables.tf, the examples/basic/terraform.tfvars SHALL provide a placeholder value for that variable.

**Validates: Requirements 6.4**

## Error Handling

### Template Generation Errors

**Invalid Service Names**:
- Service names must be valid AWS service identifiers
- Template generator should validate service name format
- Provide clear error messages for invalid names

**Missing Required Information**:
- If required template configuration is missing, fail early with descriptive errors
- List all missing required fields in error message

**File System Errors**:
- Handle cases where directories cannot be created
- Handle cases where files cannot be written
- Provide clear error messages with file paths

### Validation Errors

**Terraform Syntax Errors**:
- When validating example files, capture and display terraform validate output
- Indicate which files contain syntax errors
- Provide line numbers and error descriptions

**Documentation Synchronization Errors**:
- When variables.tf and README.md are out of sync, list missing or mismatched variables
- When outputs.tf and README.md are out of sync, list missing or mismatched outputs
- Provide suggestions for fixing synchronization issues

**Format Compliance Errors**:
- When CHANGELOG doesn't follow Keep a Changelog format, specify which sections are missing
- When version strings don't match semver, show the invalid version and expected format

## Testing Strategy

### Dual Testing Approach

This feature requires both unit tests and property-based tests to ensure comprehensive coverage:

**Unit Tests** focus on:
- Specific examples of template generation with known inputs
- Edge cases like empty variable lists or minimal configurations
- Error conditions and validation failures
- Integration between template components

**Property-Based Tests** focus on:
- Universal properties that hold across all generated templates
- Synchronization between files (variables.tf ↔ README.md)
- Structural consistency across multiple template generations
- Format compliance across randomized inputs

### Property-Based Testing Configuration

- **Library**: Use appropriate PBT library for implementation language:
  - Python: Hypothesis
  - TypeScript/JavaScript: fast-check
  - Go: gopter or rapid
  - Java: jqwik

- **Test Configuration**:
  - Minimum 100 iterations per property test
  - Each test must reference its design document property
  - Tag format: **Feature: terraform-module-template, Property {number}: {property_text}**

### Test Coverage

**Template Generation Tests**:
- Generate templates with various service names
- Generate templates with different numbers of variables and outputs
- Verify all required files are created
- Verify file contents match expected structure

**Documentation Synchronization Tests**:
- Generate random variable definitions and verify README reflects them
- Generate random output definitions and verify README reflects them
- Test that changes to Terraform files can be detected as out-of-sync with README

**Format Validation Tests**:
- Validate CHANGELOG follows Keep a Changelog format
- Validate version strings match semantic versioning
- Validate Terraform syntax in example files

**Consistency Tests**:
- Generate multiple templates and verify they have identical structure
- Verify section ordering is consistent across README files
- Verify file naming conventions are consistent

### Unit Test Examples

**Example 1: Basic Template Generation**
```
Given: Service name "s3" and minimal configuration
When: Template is generated
Then: All required files exist
And: README contains "s3" in description
And: Example files reference the module correctly
```

**Example 2: Variable Documentation**
```
Given: variables.tf with 3 variables (name, environment, tags)
When: README is generated
Then: README inputs table contains exactly 3 rows
And: Each row matches the variable definition
```

**Example 3: CHANGELOG Format**
```
Given: New template generation
When: CHANGELOG.md is created
Then: File contains "Keep a Changelog" reference
And: File contains all 6 change category headers
And: File contains [Unreleased] section
```

### Integration Testing

**End-to-End Template Usage**:
- Generate a complete template
- Customize it for a specific AWS service
- Run terraform init and terraform validate on examples
- Verify no errors occur

**Documentation Accuracy**:
- Generate template with specific variables
- Follow README instructions to use the module
- Verify instructions are accurate and complete

### Continuous Validation

**Pre-commit Checks**:
- Validate Terraform syntax before commits
- Check README/Terraform synchronization
- Verify CHANGELOG format

**CI/CD Pipeline**:
- Run all property-based tests on every commit
- Run terraform validate on all example directories
- Generate test coverage reports
