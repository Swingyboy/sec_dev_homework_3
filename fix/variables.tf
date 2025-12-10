variable "aws_region" {
  type        = string
  description = "AWS region where infrastructure is deployed"

  validation {
    condition     = contains(["us-east-1", "us-west-2", "eu-central-1", "eu-west-1"], var.aws_region)
    error_message = "Invalid AWS region. Allowed: us-east-1, us-west-2, eu-central-1, eu-west-1."
  }
}
