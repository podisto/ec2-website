variable "region" {
  description = "The AWS Region to deploy resources"
  type        = string

  validation {
    condition     = contains(["ca-central-1", "eu-west-1"], var.region)
    error_message = "Region must be one of ca-central-1 or eu-west-1."
  }
}

variable "instance_name" {
  description = "The name of EC2 instance"
  type        = string
  default     = "ec2-web-server"
}

variable "instance_type" {
  description = "The type of EC2 instance to launch"
  type        = string
}

variable "sg_name" {
  description = "The name of the security group"
  type        = string
  default     = "web-server-ec2-sg"
}