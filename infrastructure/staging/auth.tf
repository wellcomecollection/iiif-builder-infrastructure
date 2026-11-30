resource "aws_ecr_repository" "auth" {
  name         = "iiif-builder-auth"
  force_delete = true
  tags = {
    Terraform = true
    Project   = "iiif-builder"
  }
}
