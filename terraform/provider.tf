terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "arc-terraform-state-be-bkt-060326"
    key          = "arc-aws-infra-deployment-pipeline/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}