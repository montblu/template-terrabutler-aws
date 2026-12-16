provider "aws" {
  profile = var.provider_profile

  default_tags {
    tags = local.aws_default_tags
  }
}
