variable "region" {
  type        = string
  default     = "eu-north-1"
  description = "eu-north-1"
}

variable "vpc_name" {
  type        = string
  default     = "alex-vpc_v2"
  description = "alex_VPC_v2"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "VPC CIDR block"
}
variable "subnet_name" {
  type        = string
  default     = "alex-subnet_v2"
  description = "alex-subnet_v2"
}

variable "subnet_cidr" {
  type        = string
  default     = "10.0.1.0/24"
  description = "Subnet CIDR block"
}

variable "ami_id" {
  type        = string
  default     = "ami-07fb0a5bf9ae299a4"
  description = "Amazon Linux 2023 AMI ID for eu-north-1"
}

variable "instance_type" {
  type        = string
  default     = "t3.nano"
  description = "EC2 instance type"
}

variable "availability_zone" {
  type        = string
  default     = "eu-north-1a"
  description = "eu-north-1a"
}
