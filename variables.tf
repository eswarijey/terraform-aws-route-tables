variable "name_prefix" {
  description = "Prefix for tier-specific names."
  type        = string
}
variable "vpc_id" {
  description = "VPC that owns the network resources."
  type        = string
}
variable "internet_gateway_id" {
  description = "Target of the public IPv4 default route."
  type        = string
}
variable "public_subnet_ids" {
  description = "Public subnet IDs keyed by logical subnet name."
  type        = map(string)
}
variable "private_app_subnet_ids" {
  description = "Application subnets sharing the optional NAT route."
  type        = map(string)
}
variable "isolated_data_subnet_ids" {
  description = "Database subnets with local routing only."
  type        = map(string)
}

variable "tags" {
  description = "Tags shared by the lab resources."
  type        = map(string)
  default     = {}
}
