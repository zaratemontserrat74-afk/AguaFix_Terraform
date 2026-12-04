output "images_bucket_name" {
  value = aws_s3_bucket.images.bucket
}

output "front_bucket_name"{
  value = aws_s3_bucket.front.bucket
}

output "front_website_endpoint" {
  value = aws_s3_bucket_website_configuration.front.website_endpoint
}