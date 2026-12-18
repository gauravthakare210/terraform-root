terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }


   backend "s3" {
     bucket         = "jenkins-terraform-state-010101"
     key            = "infra/terraform.tfstate"
     region         = "ap-south-1"
     dynamodb_table = "jenkins-terraform-lock"
     encrypt        = true
   }
}
