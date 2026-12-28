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

data "aws_iam_policy_document" "ops_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type = "AWS"
      identifiers = [
        # Montblu SSO account
        "arn:aws:iam::101998516976:root"
      ]
    }
  }
}
