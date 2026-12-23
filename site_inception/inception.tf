module "backends" {

  source  = "montblu/inception/aws"
  version = "4.1.1"

  for_each = var.include_inception_project ? toset(concat(var.inception_projects, ["inception"])) : toset(var.inception_projects)

  name        = each.key
  name_prefix = local.resource_name_prefix
  profile     = var.provider_profile
  region      = data.aws_region.current.id
}
