resource "aws_s3_bucket" "my_remote_bucket" {
  bucket = "${var.bucket_name}"

  tags = {
    Name        = "${var.bucket_name}"
    Enviroment  = var.env
  }
}
