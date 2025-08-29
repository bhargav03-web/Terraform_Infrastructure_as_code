variable "region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  type    = string
  default = "demo-vpc"
}

variable "public_subnet_cidrs" {
  type = list(string)
  default = ["10.0.21.0/24","10.0.22.0/24","10.0.23.0/24"]
}

variable "private_subnet_cidrs" {
  type = list(string)
  default = ["10.0.31.0/24","10.0.32.0/24","10.0.33.0/24"]
}


variable "ami" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type    = string
  default = ""
}

