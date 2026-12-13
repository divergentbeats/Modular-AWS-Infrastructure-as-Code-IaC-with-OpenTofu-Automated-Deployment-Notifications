variable "aws_profile" {
  description = "Named AWS CLI profile (keeps default/internship credentials untouched)."
  type        = string
  default     = "lab-personal"
}

variable "aws_region" {
  description = "AWS region for this lab."
  type        = string
  default     = "ap-south-1"
}

variable "function_name" {
  description = "Lambda function name (must be unique within the account and region)."
  type        = string
}