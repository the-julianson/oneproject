terraform {
  required_version = ">= 1.4"
  backend "s3" {
    region         = "us-east-1"
    bucket         = "oneproject-terraform-state"
    key            = "oneproject.sandbox.json"
    encrypt        = true
    dynamodb_table = "oneproject-terraform-state"
  }
}

module "global_variables" {
  source = "../modules/global_variables"
}
