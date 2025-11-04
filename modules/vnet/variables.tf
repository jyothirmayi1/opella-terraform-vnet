variable "vnet_name" {}
variable "location" {}
variable "resource_group_name" {}
variable "address_space" {
  type = list(string)
}
variable "private_subnets" {
  type = map(string)
}
variable "public_subnets" {
  type = map(string)
}
variable "tags" {
  type    = map(string)
  default = {}
}
