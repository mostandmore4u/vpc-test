 terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # remote state storage location
   backend "s3" {
    bucket         = "remote-state-subbudevops-dev" # Must be globally unique
    key            = "vpc.tfstate" # Path inside the bucket
    region         = "us-east-1"
    encrypt        = true # Enables server-side encryption
    use_lockfile   = true # Native S3 state locking (removes DynamoDB dependency)
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

/* # Create a VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"
} */