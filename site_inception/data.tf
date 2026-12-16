data "aws_iam_policy_document" "kms_secrets" {
  version   = "2012-10-17"
  policy_id = "key-allow-users"
  statement {
    sid = "Enable IAM User Permissions"
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.id}:root"]
    }
    actions   = ["kms:*"]
    resources = ["*"]
  }
}
