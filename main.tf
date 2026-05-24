terraform {
  required_version = ">= 1.15.1"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.45.0"
    }
  }

  /*
  backend "s3" {
    bucket = "my-contacts-aws-backend"
    key    = "aws-backend/terraform.tfstate"
    region = "sa-east-1"
    use_lockfile = true
  }
*/
}

provider "aws" {
  region = "sa-east-1"

  default_tags {
    tags = {
      owner       = "davidsantos"
      managed_by  = "terraform"
      application = "mycontacts-aws"
    }
  }
}