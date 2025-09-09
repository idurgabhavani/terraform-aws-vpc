variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16" #users can override
}


variable "enable_dns_hostnames" {
    type = bool
    default = true
}

variable "common_tags" {
    type = map
    default = {} # the default value is given as empty which means it is optional
}

variable "vpc_tags" {
    type = map
    default = {}
  
}

variable "project_name" {
    type = string
  
}

variable "environment" {
    type = string
}

variable "igw_tags" {
    type = map
    default = {}

}

variable "public_subnets_cidr" {
    type = list
    #defaul
    validation {
      condition = length(var.public_subnets_cidr) == 2
      error_message = "please give 2 public valid cidr subnet"
    }
}

variable "public_subnets_tags" {
  
  default = {}
}

variable "private_subnets_cidr" {
    type = list
    #defaul
    validation {
      condition = length(var.private_subnets_cidr) == 2
      error_message = "please give 2 public valid cidr subnet"
    }
}

variable "private_subnets_tags" {
  
  default = {}
}

variable "database_subnets_cidr" {
    type = list
    #defaul
    validation {
      condition = length(var.database_subnets_cidr) == 2
      error_message = "please give 2 public valid cidr subnet"
    }
}

variable "database_subnets_tags" {
  
  default = {}
}