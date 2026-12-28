variable "provider_region" {
  type = string
}

variable "provider_profile" {
  type = string
}

variable "environment" {
  type = string
}

variable "organization" {
  type = string
}

variable "domain" {
  type = string
}

variable "global_encrypted_secrets" {
  type        = map(string)
  description = "Map of global encrypted values"
  default     = {}
}

variable "site_encrypted_secrets" {
  type        = map(string)
  description = "Map of site specific encrypted values"
  default     = {}
}

variable "subnets_public_vpc" {
  type        = list(string)
  description = "The list of public subnets for the VPC"
}

variable "subnets_private_vpc" {
  type        = list(string)
  description = "The list of private subnets for the VPC"
}

variable "availability_zones_suffixes" {
  type    = list(string)
  default = ["a", "b", "c"]
}

variable "vpc_cidr" {
  type = string
}
