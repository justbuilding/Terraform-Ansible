# Terraform变量定义

variable "aws_region" {
  description = "AWS区域"
  type        = string
  default     = "us-east-1"
}

variable "instance_count" {
  description = "EC2实例数量"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "EC2实例类型"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "key_name" {
  description = "SSH密钥名称"
  type        = string
  default     = "my-key"
}
