resource "aws_ecr_repository" "iiif_builder" {
  name = "iiif-builder"
}

resource "aws_ecr_repository" "dashboard" {
  name = "iiif-builder-dashboard"
}

resource "aws_ecr_repository" "workflow_processor" {
  name = "workflow-processor"
}

resource "aws_ecr_repository" "job_processor" {
  name = "job-processor"
}