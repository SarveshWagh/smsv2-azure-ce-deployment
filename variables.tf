# Azure variables
variable "az-resource_group_name" {
    type        = string
    description = "Name of the azure resource group where the CE node has to be created"
}

variable "az-location" {
    type        = string
    description = "Location of the azure CE node"
}

variable "az-smsv2-site-slo-subnet-id" {
    type        = string
    description = "SLO Subnet ID"
}

variable "az-smsv2-site-sli-subnet-id" {
    type        = string
    description = "SLI Subnet ID"
}

variable "az-name" {
    type        = string
    description = "Zone where the azure CE node will be deployed"
}

variable "publisher-name" {
    type        = string
    description = "CE Image publisher name"
}

variable "version-name" {
    type        = string
    description = "CE Image version"
}

variable "offer-name" {
    type        = string
    description = "CE Image offer name"
}

variable "sku-name" {
    type        = string
    description = "CE image sku"
}

variable "az-ce-node-size" {
    type        = string
    description = "Size of the azure CE node"
}

variable "storage_account_type" {
    type        = string
    description = "CE OS disk type"
}

variable "disk_size_gb" {
    type        = number
    description = "CE OS disk size in GBs"
}

variable "az-smsv2-site-ssh-key-name" {
    type        = string
    description = "Public key name"
}

variable "az-smsv2-site-ssh-key-location" {
    type        = string
    description = "Admin ssh key location"
}

# XC variables
variable "api_p12_file" {
  type        = string
  description = "REQUIRED:  This is the path to the Volterra API Key.  See https://volterra.io/docs/how-to/user-mgmt/credentials"
}

variable "api_url" {
  type        = string
  description = "REQUIRED:  This is your Volterra API url"
}

variable "prefix" {
  type        = string
}

variable "description" {
  type = string
}

variable "virtual-site-name" {
  type        = string
  description = "Name of the virtual site"
}
