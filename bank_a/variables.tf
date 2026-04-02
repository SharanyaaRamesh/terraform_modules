variable "region" {}

variable "instance_type" {
  default = "t3.micro"
}

variable "project" {
  default = "bankA"
}

variable "iam_role_name" {
  default = "bankA-ec2-role"
}

variable "allowed_cidr" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "ingress_ports" {
  type    = list(number)
  default = [22, 80]
}

variable "common_tags" {
  type = map(string)

  default = {
    Environment = "dev"
    Project     = "bankA"
  }
}