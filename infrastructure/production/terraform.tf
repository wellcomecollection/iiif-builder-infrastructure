provider "aws" {
  alias  = "ecs"
  region = var.region

  profile = "wcdev"

  default_tags {
    tags = merge(local.common_tags, local.ecs_tags)
  }
}

# client-provided role cannot tag S3 buckets, so buckets use this provider without default_tags
provider "aws" {
  alias  = "untagged"
  region = var.region

  profile = "wcdev"
}

provider "aws" {
  region = var.region

  profile = "wcdev"

  default_tags {
    tags = local.common_tags
  }
}

provider "aws" {
  assume_role {
    role_arn = "arn:aws:iam::760097843905:role/platform-read_only"
  }

  alias  = "platform"
  region = var.region

  profile = "wellcome-az"
}

provider "aws" {
  assume_role {
    role_arn = "arn:aws:iam::975596993436:role/storage-read_only"
  }

  alias  = "storage"
  region = var.region

  profile = "wellcome-az"
}


provider "aws" {
  assume_role {
    role_arn = "arn:aws:iam::299497370133:role/workflow-read_only"
  }

  alias  = "workflow"
  region = var.region

  profile = "wellcome-az"
}


terraform {
  required_version = ">= 1.16"

  backend "s3" {
    bucket = "dlcs-remote-state"
    key    = "iiif-builder/production/terraform.tfstate"
    region = "eu-west-1"

    profile = "wcdev"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.90"
    }
  }
}