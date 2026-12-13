locals {
  tags = {
    project = "devops-lab-opentofu"
    lab     = "lab2-lambda"
  }

  notify_script = abspath("${path.module}/../../scripts/notify.py")
}

module "function" {
  source = "../../modules/lambda-function"

  function_name = var.function_name
  tags          = local.tags

  environment_variables = {
    LAB_NAME = "lab2-lambda"
  }
}

resource "terraform_data" "notify_lambda" {
  depends_on = [module.function]

  input = module.function.function_arn

  provisioner "local-exec" {
    when    = create
    command = "py -3.12 \"${local.notify_script}\" --service Lambda --name \"${module.function.function_name}\" --arn \"${module.function.function_arn}\" --region \"${var.aws_region}\""
  }
}