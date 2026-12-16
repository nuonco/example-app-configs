variable "function_name" {
  type = string
}

variable "region" {
  type = string
}

variable "install_id" {
  type = string
}

variable "workload_boundary_arn" {
  type        = string
  default     = ""
  description = "Permissions boundary policy ARN to attach to every role this module creates."
}
