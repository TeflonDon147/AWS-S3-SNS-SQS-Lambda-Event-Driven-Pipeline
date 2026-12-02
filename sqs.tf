# created SQS queue

resource "aws_sqs_queue" "teflon" {
  name = "maya-sqs-queue"
}

# Allow SNS to send messages to SQS

data "aws_iam_policy_document" "sqs_policy" {
  statement {
    sid    = "AllowSNSToSendMessage"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["sns.amazonaws.com"]
    }

    actions = [
      "sqs:SendMessage"
    ]

    resources = [
      aws_sqs_queue.teflon.arn
    ]

    condition {
      test     = "ArnEquals"
      variable = "aws:SourceArn"

      values = [
        aws_sns_topic.teflon.arn
      ]
    }
  }
}

#  Attach policy to SQS queue

resource "aws_sqs_queue_policy" "teflon" {
  queue_url = aws_sqs_queue.teflon.id
  policy    = data.aws_iam_policy_document.sqs_policy.json
}

# subscribe my SQS to my SNS topic

resource "aws_sns_topic_subscription" "sqs_subscription" {
  topic_arn = aws_sns_topic.teflon.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.cc_queue.arn

  raw_message_delivery = true

  depends_on = [
    aws_sqs_queue_policy.cc_queue_policy
  ]
}
