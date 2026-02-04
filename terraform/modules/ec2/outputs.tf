# EC2模块输出变量

output "instance_ids" {
  description = "EC2实例ID列表"
  value       = aws_instance.web.*.id
}

output "public_ips" {
  description = "EC2实例公网IP列表"
  value       = aws_instance.web.*.public_ip
}

output "private_ips" {
  description = "EC2实例内网IP列表"
  value       = aws_instance.web.*.private_ip
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "security_group_id" {
  description = "安全组ID"
  value       = aws_security_group.web.id
}
