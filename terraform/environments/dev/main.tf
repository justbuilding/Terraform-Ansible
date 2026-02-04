# 开发环境配置

module "ec2" {
  source = "../../modules/ec2"
  
  environment    = "dev"
  aws_region     = var.aws_region
  instance_count = 2
  instance_type  = "t2.micro"
  ami_id         = var.ami_id
  key_name       = var.key_name
}

# 输出变量，用于Ansible动态Inventory
output "dev_instances" {
  value = module.ec2.instance_ids
}

output "dev_instance_ips" {
  value = module.ec2.public_ips
}
