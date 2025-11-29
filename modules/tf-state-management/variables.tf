variable "bucket_name" {
  description = "The name of the S3 bucket"
  type = string

  validation {
     condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name)) && !can(regex("^\\d{1,3}(\\.[0-9]{1,3}){3}$", var.bucket_name))
    error_message = "Bucket name must be between 3 and 63 characters and contain only lowercase letters, numbers, dots, and hyphens."
  }
}