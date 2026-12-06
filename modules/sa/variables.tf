variable "env" {
  description = "Environment name"
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]{1,16}$", var.env))
    error_message = "The env value must contain only lowercase letters and numbers, and must be between 1 and 16 characters."
  }

}

variable "resource_group_name" {
  description = "Resource_group_name"
  type        = string
}

variable "location" {
  description = "Azure location for the Resource Group"
  type        = string
}

variable "common_tags" {
  description = "common_tags"
  type    = map(string)
  default = {}
}
