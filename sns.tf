# create an SNS topic

resource "aws_sns_topic" "teflon" {
  name = "Maya-topic"
}

# subscribe the SNS topic

resource "aws_sns_topic_subscription" "user_updates_email_target" {
  topic_arn = aws_sns_topic.teflon.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

# policy to give SNS permission to publish object from s3

data "aws_iam_policy_document" "topic" {
  statement {
    sid    = "AllowS3ToPublish"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["s3.amazonaws.com"]
    }

    actions = [
      "SNS:Publish"
    ]

    resources = [
      aws_sns_topic.teflon.arn
    ]

    condition {
      test     = "ArnEquals"
      variable = "aws:SourceArn"

      values = [
        aws_s3_bucket.teflon.arn
      ]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"

      values = [
        data.aws_caller_identity.current.account_id
      ]
    }
  }
}

# attached the policy to my SNS topic

resource "aws_sns_topic_policy" "teflon" {
  arn    = aws_sns_topic.teflon.arn
  policy = data.aws_iam_policy_document.topic.json
}


# Granting Lambda permission to retrieve and delete messages from SQS.

resource "aws_iam_role" "lambda_role" {
  name = "maya-sqs-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "lambda.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

# Attach SQS permission to lambda

resource "aws_iam_role_policy_attachment" "lambda_sqs" {
  role = aws_iam_role.lambda_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaSQSQueueExecutionRole"
}