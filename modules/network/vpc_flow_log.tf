resource "aws_flow_log" "this" {
  log_destination          = aws_s3_bucket.flow_log.arn
  log_destination_type     = "s3"
  max_aggregation_interval = 600
  tags = {
    Name = "${var.env}-${var.product}-vpc-flowlog"
  }
  traffic_type = "ALL"
  vpc_id       = aws_vpc.this.id
  destination_options {
    file_format                = "parquet"
    hive_compatible_partitions = false
    per_hour_partition         = false
  }
}

resource "aws_s3_bucket" "flow_log" {
  bucket = "${var.env}-${var.product}-vpc-flowlog"
}

resource "aws_s3_bucket_public_access_block" "flow_log" {
  bucket                  = aws_s3_bucket.flow_log.bucket
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_policy" "flow_log" {
  bucket = aws_s3_bucket.flow_log.bucket
  policy = jsonencode({
    Id = "AWSLogDeliveryWrite"
    Statement = [{
      Action = "s3:PutObject"
      Condition = {
        ArnLike = {
          "aws:SourceArn" = "arn:aws:logs:ap-northeast-1:${var.account_id}:*"
        }
        StringEquals = {
          "aws:SourceAccount" = var.account_id
          "s3:x-amz-acl"      = "bucket-owner-full-control"
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "delivery.logs.amazonaws.com"
      }
      Resource = "${aws_s3_bucket.flow_log.arn}/AWSLogs/${var.account_id}/*"
      Sid      = "AWSLogDeliveryWrite1"
      }, {
      Action = "s3:GetBucketAcl"
      Condition = {
        ArnLike = {
          "aws:SourceArn" = "arn:aws:logs:ap-northeast-1:${var.account_id}:*"
        }
        StringEquals = {
          "aws:SourceAccount" = var.account_id
        }
      }
      Effect = "Allow"
      Principal = {
        Service = "delivery.logs.amazonaws.com"
      }
      Resource = aws_s3_bucket.flow_log.arn
      Sid      = "AWSLogDeliveryAclCheck1"
    }]
    Version = "2012-10-17"
  })
}

resource "aws_s3_bucket_server_side_encryption_configuration" "flow_log" {
  bucket = aws_s3_bucket.flow_log.bucket
  rule {
    blocked_encryption_types = ["SSE-C"]
    bucket_key_enabled       = true
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "flow_log" {
  bucket = aws_s3_bucket.flow_log.bucket

  transition_default_minimum_object_size = "all_storage_classes_128K"
  rule {
    id     = "lifecycle-vpc-flowlog"
    status = "Enabled"
    expiration {
      days = 30
    }
    transition {
      days          = 7
      storage_class = "DEEP_ARCHIVE"
    }
  }
}
