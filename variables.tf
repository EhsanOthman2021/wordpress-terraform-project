variable "region" {
  type    = string
  default = "eu-west-3"
}

variable "namespace" {
  type    = string
  default = "datascientest"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type = string
}

variable "db_name" {
  type    = string
  default = "wordpressdb"
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "ebs_size" {
  type    = number
  default = 10
}