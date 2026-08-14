terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3 = "http://localhost:4566"
  }

  s3_use_path_style = true
}

locals {
  apps = {
    vendas = {
      bucket_name = "app-frontend-vendas"
    }
    admin = {
      bucket_name = "app-frontend-admin"
    }
    cliente = {
      bucket_name = "app-frontend-cliente"
    }
  }
}

resource "aws_s3_bucket" "app" {
  for_each = local.apps

  bucket = each.value.bucket_name
}

resource "aws_s3_bucket_website_configuration" "app_website" {
  for_each = local.apps

  bucket = aws_s3_bucket.app[each.key].id

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_public_access_block" "public_access_block" {
  for_each = local.apps

  bucket = aws_s3_bucket.app[each.key].id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "bucket_policy" {
  for_each = local.apps

  bucket = aws_s3_bucket.app[each.key].id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.app[each.key].arn}/*"
      }
    ]
  })

  depends_on = [
    aws_s3_bucket_public_access_block.public_access_block
  ]
}

resource "aws_s3_object" "index" {
  for_each = local.apps

  bucket       = aws_s3_bucket.app[each.key].id
  key          = "index.html"
  source       = "${path.module}/index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "style" {
  for_each = local.apps

  bucket       = aws_s3_bucket.app[each.key].id
  key          = "style.css"
  source       = "${path.module}/style.css"
  content_type = "text/css"
}

resource "aws_s3_object" "script" {
  for_each = local.apps

  bucket       = aws_s3_bucket.app[each.key].id
  key          = "script.js"
  source       = "${path.module}/script.js"
  content_type = "application/javascript"
}