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

variable "bucket_name" {
  description = "Globally unique S3 bucket name."
  type        = string
}