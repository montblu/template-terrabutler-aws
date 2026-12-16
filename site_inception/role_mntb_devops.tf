# Policy to MontBlu users
resource "aws_iam_policy" "mntb" {
  description = "Managed by Terraform"
  name        = "${local.resource_name_prefix}_devops_mntb"
  policy      = data.aws_iam_policy_document.ops.json
}

# Role to MontBlu users
resource "aws_iam_role" "mntb" {
  name               = "${local.resource_name_prefix}-devops-mntb"
  assume_role_policy = data.aws_iam_policy_document.ops_assume_role
  description        = "Managed by Terraform"
  tags = {
    ManagedByTerraform = "true"
  }
}

# Required Permissions
resource "aws_iam_role_policy_attachment" "mntb_policy" {
  role       = aws_iam_role.mntb.name
  policy_arn = aws_iam_policy.mntb.arn
}
