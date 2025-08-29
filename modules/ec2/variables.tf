variable "ec2_name" {}
variable "subnet_id" {}
variable "vpc_id" {}
variable "ami" {}
variable "instance_type" {}
variable "key_name" {
  description = "The name of the key pair to use for SSH access"
  type        = string
  default     = ""
}
