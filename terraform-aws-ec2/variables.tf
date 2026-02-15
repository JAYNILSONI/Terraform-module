variable "instance_type" {
  description = "The type of EC2 instance to launch (e.g., t3.micro, t3.small, t3.medium)"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][0-9][a-z]?\\.(nano|micro|small|medium|large|xlarge|[0-9]+xlarge)$", var.instance_type))
    error_message = "Instance type must be a valid EC2 instance type format (e.g., t3.micro, m5.large)."
  }
}

variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string

  validation {
    condition     = can(regex("^ami-[a-f0-9]{8,}$", var.ami_id))
    error_message = "AMI ID must be a valid format starting with 'ami-' followed by hexadecimal characters."
  }
}

variable "subnet_id" {
  description = "The VPC subnet ID where the EC2 instance will be launched"
  type        = string

  validation {
    condition     = can(regex("^subnet-[a-f0-9]{8,}$", var.subnet_id))
    error_message = "Subnet ID must be a valid format starting with 'subnet-' followed by hexadecimal characters."
  }
}

variable "name" {
  description = "Name of the EC2 instance (used in the Name tag)"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "tags" {
  description = "A map of additional tags to add to the EC2 instance"
  type        = map(string)
  default     = {}
}
