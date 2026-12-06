variable "location" {
  type    = string
  default = "South India"
}

variable "resource_group_name" {
  type    = string
  default = "rg-nemo-inference-platform"
}

variable "openai_account_name" {
  description = "Azure Open AI Account Name"
  type = string
}

variable "vnet_name" {
  type    = string
  default = "vnet-nemo"
}

variable "subnet_name" {
  type    = string
  default = "snet-nemo"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.10.0.0/16"]
}

variable "subnet_address_prefixes" {
  type    = list(string)
  default = ["10.10.4.0/22"]
}
