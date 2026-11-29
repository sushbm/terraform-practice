resource "aws_s3_bucket" "name" {
  bucket = "my-unique-s3-bucket-name"

  depends_on = [aws_instance.name] # Ensure that the S3 bucket is created after the EC2 instance
}