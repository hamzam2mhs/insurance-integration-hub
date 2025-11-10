terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
  backend "s3" {
    bucket         = "terraform-state-022499007793-ca-central-1"
    key            = "global/terraform.tfstate"
    region         = "ca-central-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

locals {
  project = "insurance-integration-hub"
  env     = "dev"
}

provider "aws" {
  region = "ca-central-1"

  default_tags {
    tags = {
      Project = local.project
      Env     = local.env
    }
  }
}

