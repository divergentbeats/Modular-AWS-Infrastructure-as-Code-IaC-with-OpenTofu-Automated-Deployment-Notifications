variable "name" {
  description = "Globally unique S3 bucket name."
  type        = string
}

variable "tags" {
  description = "Tags applied to the bucket."
  type        = map(string)
  default     = {}
}

variable "force_destroy" {
  description = "Allow bucket deletion when objects remain (lab only)."
  type        = bool
  default     = true
}

variable "enable_versioning" {
  description = "Enable bucket versioning."
  type        = bool
  default     = true
}