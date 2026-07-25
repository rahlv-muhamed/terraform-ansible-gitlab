variable "project_id" {}
variable "region" {}
variable "zone" {}

variable "vpc_name" {}
variable "subnet_name" {}
variable "subnet_cidr" {}

variable "vm_name" {}
variable "machine_type" {}

variable "public_key" {
  description = "SSH public key to add to the VM"
}
