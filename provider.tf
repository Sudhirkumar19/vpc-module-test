terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket ="clouddevopslearning-remote-state"
    key = "expense-vpc" # always use a different key for each project , and it should be unique and mandatory
    region = "us-east-1"
    dynamodb_table = "81s-locking"
  }


}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}