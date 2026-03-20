variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "roboshop"
}

variable "environment" {
  description = "The environment for the instances (e.g., dev, prod)"
  type        = string
  default     = "dev"
}

variable "instance_names" {
  description = "List of instance names to create"
  type        = list(string)
  default     = ["catalogue", "mongodb"]
}

variable "ami_id" {
  description = "The AMI ID to use for the instances"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "region" {
  description = "The AWS region to deploy the instances"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  default     = "t2.micro"
}

variable "sg_ids" {
  description = "List of security group IDs to associate with the instances"
  type        = list(string)
  default     = ["sg-0e3e5d0160ba94b0b"]
}

