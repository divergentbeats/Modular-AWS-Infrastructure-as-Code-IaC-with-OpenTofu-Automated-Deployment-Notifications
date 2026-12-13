locals {
  tags = {
    project = "devops-lab-opentofu"
    lab     = "lab1-s3"
  }

  notify_script = abspath("${path.module}/../../scripts/notify.py")
}

module "bucket" {
  source = "../../modules/s3-bucket"

  name = var.bucket_name
  tags = local.tags
}

resource "terraform_data" "notify_bucket" {
  depends_on = [module.bucket]

  input = module.bucket.bucket_arn

  provisioner "local-exec" {
    when    = create
    command = "py -3.12 \"${local.notify_script}\" --service S3 --name \"${module.bucket.bucket_id}\" --arn \"${module.bucket.bucket_arn}\" --region \"${var.aws_region}\""
  }
}