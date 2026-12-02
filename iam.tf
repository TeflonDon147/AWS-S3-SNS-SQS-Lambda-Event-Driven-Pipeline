
data "aws_iam_policy_document" "cc_sqs_kms" {

  # Allow the AWS account to manage the KMS key.
  statement {
    sid    = "EnableIAMPolicies"
    effect = "Allow"

    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
      ]
    }

    actions = ["kms:*"]
    resources = ["*"]
  }

  # Allow S3 to publish notifications to the encrypted SQS queue.
  statement {
    sid    = "AllowSNSToUseKMS"
    effect = "Allow"

    principals {
      type = "Service"
      identifiers = ["sns.amazonaws.com"]
    }

    actions = [
      "kms:GenerateDataKey",
      "kms:Decrypt"
    ]

    resources = ["*"]

    condition {
      test     = "ArnEquals"
      variable = "aws:SourceArn"

      values = [
        aws_sns_topic.teflon.arn
      ]
    }
  }
}