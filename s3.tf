# creatE s3 bucket

resource "aws_s3_bucket" "teflon" {
  bucket        = lower("${random_pet.pet-name.id}-${random_integer.int.result}")
  force_destroy = true

  tags = {
    Name = "Myson"
  }
}

# create random_pet, to give bucket a unique name

resource "random_pet" "pet-name" {
  length = 1
  prefix = "Mickiy"
}

resource "random_integer" "int" {
  max = 147
  min = 1
}

# Configure bucket versioning

resource "aws_s3_bucket_versioning" "teflon" {
  bucket = aws_s3_bucket.teflon.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Configure bucket notification

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket = aws_s3_bucket.teflon.id

  topic {
    topic_arn = aws_sns_topic.teflon.arn

    events = [
      "s3:ObjectCreated:*",
      "s3:ObjectRemoved:*"
    ]
  }

  depends_on = [
    aws_sns_topic_policy.teflon
  ]
}