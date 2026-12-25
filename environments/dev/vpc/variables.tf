variable "vpc_cidr" {
  type        = string
  description = "range of vpc_cidr"
}

variable "environment" {
  type        = string
  description = "define the environment"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "public subnet cidrs range"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "private subnet cidr range"
}

variable "availability_zones" {
  type        = list(string)
  description = "define availability zones"
}

variable "common_tags" {
  type        = map(string)
  description = "define tags"
}


variable "security_groups" {
  description = "vpc-security-groups"
  type = map(object({

    description = string

    ingress_rules = list(object({

      from_port   = number
      to_port     = number
      protocol    = string
      description = string
      cidr_blocks = list(string)
    }))
    egress_rules = list(object({

      from_port   = number
      to_port     = number
      protocol    = string
      description = string
      cidr_blocks = list(string)

    }))

  }))
}