terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.21"
    }
  }

  required_version = ">= 1.2"

  backend "s3" {
    bucket = "ec2-website-tf-state-bucket"
    key = "dev/terraform.tfstate"
    region = "ca-central-1"
    encrypt = true
    use_lockfile = true
  }
}