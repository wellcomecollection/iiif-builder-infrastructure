data "aws_caller_identity" "current" {}

locals {
  environment     = "stage"
  environment_alt = "stageprd"
  name            = "iiif-builder"
  full_name       = "${local.name}-${local.environment}"

  # Common tags to be assigned to most resources
  common_tags = {
    "Environment" = local.environment
    "Terraform"   = true
    "Project"     = local.name
  }

  # ECS services and task definitions must carry this tag; the upstream task_definition module
  # hard-codes tags = {}, so it is applied via default_tags on the aws.ecs provider
  ecs_tags = {
    "github.com/project-slug" = "wellcomecollection/iiif-builder"
  }

  account_id = data.aws_caller_identity.current.account_id
}

variable "region" {
  default = "eu-west-1"
}