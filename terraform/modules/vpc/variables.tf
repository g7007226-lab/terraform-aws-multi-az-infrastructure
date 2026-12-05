variable "vpc_name" {}
variable "vpc_cidr" {
    validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "The vpc_cidr must be a valid CIDR block."
  }
}
variable "tags" {}

