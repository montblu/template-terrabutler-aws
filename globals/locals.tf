locals {

  domain_tld = split(".", var.domain)[1]

  resource_name_prefix = join(
    "-",
    [
      var.organization,
      var.environment
    ],
  )

  aws_default_tags = {
    ManagedByTerraform = "yes"
    Billing            = var.organization
    TerraformWorkspace = terraform.workspace
    Environment        = var.environment
  }

  availability_zones = [
    for suff in var.availability_zones_suffixes :
    "${var.provider_region}${suff}"
  ]

  encrypted_secrets = merge(
      var.global_encrypted_secrets,
      var.site_encrypted_secrets
  )

  terrabutler_environments = yamldecode(file("../configs/settings.yml")).environments.permanent
}
