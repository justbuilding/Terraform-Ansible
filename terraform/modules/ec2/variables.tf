# EC2模块变量定义

variable "environment" {
  description = "环境名称（dev/test/prod）"
  type        = string
}

variable "aws_region" {
  description = "AWS区域"
  type        = string
}

variable "instance_count" {
  description = "EC2实例数量"
  type        = number
}

variable "instance_type" {
  description = "EC2实例类型"
  type        = string
}

variable "ami_id" {
  description = "AMI ID"
  type        = string
}

variable "key_name" {
  description = "SSH密钥名称"
  type        = string
}
