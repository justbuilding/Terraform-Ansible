# Terraform + Ansible 混合编排项目

## 📋 项目概述

这是一个基于 Terraform + Ansible 混合编排的自动化运维示例项目，实现了多云环境下的基础设施管理和配置部署。

### 核心思想
- **Terraform**：负责基础设施的生命周期管理（创建、更新、销毁）
- **Ansible**：负责配置管理和应用部署
- **混合编排**：通过动态 Inventory、输出变量等机制实现两者无缝集成

### 技术栈
- Terraform 1.6+ - 基础设施即代码
- Ansible 2.15+ - 配置管理
- AWS EC2 - 云服务器
- Nginx - Web 服务器

## 📁 项目结构

```
├── terraform/                 # Terraform 配置目录
│   ├── main.tf               # 主配置文件
│   ├── variables.tf          # 变量定义
│   ├── modules/              # Terraform 模块
│   │   └── ec2/              # EC2 实例模块
│   │       ├── main.tf       # 模块主配置
│   │       ├── variables.tf  # 模块变量
│   │       └── outputs.tf    # 模块输出
│   └── environments/         # 环境配置
│       ├── dev/              # 开发环境
│       ├── test/             # 测试环境
│       └── prod/             # 生产环境
├── ansible/                  # Ansible 配置目录
│   ├── ansible.cfg           # Ansible 配置文件
│   ├── playbooks/            # Playbook 目录
│   │   └── web_server.yml    # Web 服务器配置
│   ├── roles/                # 角色目录
│   │   ├── common/           # 通用配置角色
│   │   └── nginx/            # Nginx 配置角色
│   └── inventory/            # Inventory 目录
│       └── terraform.py      # 动态 Inventory 脚本
└── docs/                     # 文档目录
```

## 🚀 快速开始

### 1. 前提条件

- 安装 Terraform 1.6+：https://www.terraform.io/downloads.html
- 安装 Ansible 2.15+：https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html
- 配置 AWS 凭证：https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-files.html

### 2. 基础设施部署（Terraform）

```bash
# 进入开发环境目录
cd terraform/environments/dev

# 初始化 Terraform
terraform init

# 查看计划
terraform plan

# 应用部署
terraform apply -auto-approve

# 查看输出
terraform output
```

### 3. 配置管理（Ansible）

```bash
# 进入 Ansible 目录
cd ../../ansible

# 测试连接性
ansible all -m ping

# 执行 Web 服务器配置
ansible-playbook playbooks/web_server.yml
```

### 4. 验证部署

```bash
# 查看服务器信息
curl http://$(terraform output -raw dev_instance_ips | jq -r '.[0]')
```

## 📚 使用指南

### 环境管理

项目支持多环境部署，每个环境有独立的配置文件：

- **开发环境**：`terraform/environments/dev/`
- **测试环境**：`terraform/environments/test/`
- **生产环境**：`terraform/environments/prod/`

### 模块开发

创建新的 Terraform 模块：

```bash
mkdir -p terraform/modules/{module_name}/
touch terraform/modules/{module_name}/{main,variables,outputs}.tf
```

### 角色开发

创建新的 Ansible 角色：

```bash
ansible-galaxy init roles/{role_name}
```

### 动态 Inventory

Ansible 会自动从 Terraform 状态文件中获取主机信息：

```bash
# 查看动态 Inventory
ansible-inventory --list

# 查看特定主机信息
ansible-inventory --host <hostname>
```

## 🔧 最佳实践

### Terraform 最佳实践

1. **使用模块**：将常用基础设施模式封装为模块
2. **状态管理**：使用远程后端（S3 + DynamoDB）存储状态文件
3. **变量分离**：按环境分离变量文件
4. **输出变量**：通过输出变量与 Ansible 集成
5. **计划预览**：执行 `terraform plan` 查看变更影响

### Ansible 最佳实践

1. **角色复用**：将配置任务封装为可复用的角色
2. **幂等性**：确保 Playbook 可以安全重复执行
3. **动态 Inventory**：自动适应基础设施变化
4. **Check 模式**：执行 `ansible-playbook --check` 验证变更
5. **Vault 加密**：使用 `ansible-vault` 加密敏感信息

### 混合编排最佳实践

1. **清晰分工**：Terraform 负责基础设施，Ansible 负责配置
2. **状态共享**：通过动态 Inventory 实现状态同步
3. **流水线集成**：结合 CI/CD 实现自动化部署
4. **版本控制**：所有代码纳入 Git 管理
5. **变更审计**：通过 Git 提交记录实现变更追踪

## 🔒 安全注意事项

1. **AWS 凭证**：不要将 AWS 凭证硬编码到配置文件中
2. **SSH 密钥**：使用安全的 SSH 密钥管理方案
3. **状态文件**：远程状态文件启用加密和访问控制
4. **最小权限**：为 Terraform 和 Ansible 分配最小权限
5. **定期轮换**：定期轮换凭证和密钥

## 📈 性能优化

1. **并行执行**：利用 Terraform 的并行创建能力
2. **Ansible 并发**：调整 `forks` 参数提高并发数
3. **模块复用**：减少重复代码，提高部署速度
4. **增量更新**：只更新变更的资源和配置
5. **缓存机制**：合理使用 Terraform 缓存

## 🤝 团队协作

1. **代码审查**：所有变更必须通过代码审查
2. **分支管理**：采用 Git Flow 或 GitHub Flow
3. **状态锁**：启用 Terraform 状态锁避免冲突
4. **文档更新**：及时更新项目文档
5. **知识共享**：定期分享最佳实践

## 📌 常见问题

### 1. Terraform 初始化失败

```bash
# 检查 AWS 凭证
aws configure list

# 检查网络连接
ping -c 1 registry.terraform.io
```

### 2. Ansible 连接失败

```bash
# 检查 SSH 密钥
ssh -i ~/.ssh/id_rsa ec2-user@<public_ip>

# 检查安全组规则
aws ec2 describe-security-groups --group-ids <sg-id>
```

### 3. 动态 Inventory 无法获取主机

```bash
# 检查 Terraform 状态文件
terraform state list

# 检查动态 Inventory 脚本
python3 ansible/inventory/terraform.py --list
```

## 🚀 高级功能

### 1. 多云支持

项目架构支持扩展到其他云平台：

- **Azure**：添加 Azure Provider 和模块
- **GCP**：添加 GCP Provider 和模块
- **阿里云**：添加阿里云 Provider 和模块

### 2. CI/CD 集成

示例 GitHub Actions 配置：

```yaml
name: Terraform + Ansible Deployment

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Terraform
      uses: hashicorp/setup-terraform@v2
      with:
        terraform_version: 1.6.0
    
    - name: Setup Ansible
      uses: ansible/setup-ansible@v1
      with:
        ansible-version: 2.15.0
    
    - name: Terraform Init
      run: terraform init
      working-directory: ./terraform/environments/dev
    
    - name: Terraform Plan
      run: terraform plan
      working-directory: ./terraform/environments/dev
    
    - name: Terraform Apply
      run: terraform apply -auto-approve
      working-directory: ./terraform/environments/dev
    
    - name: Ansible Playbook
      run: ansible-playbook playbooks/web_server.yml
      working-directory: ./ansible
```

### 3. 监控和日志

集成监控和日志系统：

- **Prometheus**：监控基础设施指标
- **Grafana**：可视化监控数据
- **ELK Stack**：日志收集和分析
- **CloudWatch**：AWS 资源监控

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📞 联系方式

如有问题或建议，请通过以下方式联系：

- Email: example@example.com
- GitHub: https://github.com/example/terraform-ansible-demo

---

**✨ 自动化运维，让 DevOps 更简单！**
