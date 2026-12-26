terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws   = { source = "hashicorp/aws", version = "~> 5.0" }
    local = { source = "hashicorp/local", version = "~> 2.4" }
    null  = { source = "hashicorp/null", version = "~> 3.2" }
  }
  backend "s3" {
    bucket = "techfest-tf-state-fa24b1-se-056"
    key    = "techfest/terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = var.aws_region
}
