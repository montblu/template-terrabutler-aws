module "backends" {

  source  = "montblu/inception/aws"
  version = "4.1.1"

  for_each = var.include_inception_project ? toset(concat(var.inception_projects, ["inception"])) : toset(var.inception_projects)

  name        = each.key
  name_prefix = local.resource_name_prefix
  profile     = var.provider_profile
  region      = data.aws_region.current.region

  s3_enable_versioning     = var.enable_versioning
  s3_disable_force_destroy = var.disable_force_destroy
}
