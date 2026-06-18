variable "cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnet1_cidr" {
  description = "CIDR block for subnet 1"
  type        = string
}

variable "subnet2_cidr" {
  description = "CIDR block for subnet 2"
  type        = string
}

variable "subnet1_az" {
  description = "Availability zone for subnet 1"
  type        = string
}

variable "subnet2_az" {
  description = "Availability zone for subnet 2"
  type        = string
}

variable "sg_name" {
  description = "Name of the security group"
  type        = string
}


variable "ami" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}


variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}


variable "alb_name" {
  description = "Name of the Application Load Balancer"
  type        = string
}

variable "target_group_name" {
  description = "Name of the ALB target group"
  type        = string
}