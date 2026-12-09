module "s3_bucket" {
  source = "github.com/sushbm/terraform-provider-aws.git"

  bucket = "my-s3-bucketohkdthknvxghk"
  acl    = "private"

  control_object_ownership = true
  object_ownership         = "ObjectWriter"

  versioning = {
    enabled = true
  }
}