# 主配置文件 - Terraform + Ansible 混合编排项目

terraform {
  required_version = ">= 1.6.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }
  
  backend "s3" {
    bucket         = "terraform-state-bucket"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
  }
}

# 云提供商配置
provider "aws" {
  region = var.aws_region
}

# 输出变量，用于Ansible动态Inventory
export "aws_instances" {
  value = aws_instance.web.*.id
}

export "aws_instance_ips" {
  value = aws_instance.web.*.public_ip
}
