vpc_cidr             = "10.0.0.0/16"
environment          = "dev"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
availability_zones   = ["ap-south-1a", "ap-south-1b"]

common_tags = {
  Environment = "dev"
  Project     = "aws-vpc-terraform"
  ManagedBy   = "Terraform"
  Owner       = "DevOps,platform-team"
}

security_groups = {

  web-sg = {
    description = "Web Security Group"
    ingress_rules = [
      {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        description = "HTTP"
        cidr_blocks = ["0.0.0.0/0"]
      },
      {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        description = "HTTPS"

        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        description = "All Outbound"

        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    tags = {
      Application = "frontend"
    }
  }
  //application security_group
  app-sg = {
    description = "Application Security Group"
    ingress_rules = [
      {
        from_port   = 8080
        to_port     = 8080
        protocol    = "tcp"
        description = "Spring Boot"

        cidr_blocks = ["10.0.0.0/16"]
      }
    ]
    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        description = "All"

        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    tags = {
      Application = "backend"
    }
  }
  //bastion security group
  bastion-sg = {
    description = "Bastion"
    ingress_rules = [
      {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        description = "SSH"

        cidr_blocks = ["10.0.0.0/16"]
      }
    ]
    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        description = "All"

        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    tags = {
      Application = "bastion"
    }
  }
}
