#!/usr/bin/env python3
"""
Ansible Dynamic Inventory script for Terraform
This script reads Terraform state files and generates Ansible inventory
"""

import json
import os
import sys
from argparse import ArgumentParser

# 默认状态文件路径
DEFAULT_STATE_PATH = "../terraform/environments/dev/terraform.tfstate"

def get_terraform_state(state_path):
    """读取Terraform状态文件"""
    if not os.path.exists(state_path):
        print(f"Error: State file {state_path} not found", file=sys.stderr)
        sys.exit(1)
    
    with open(state_path, 'r') as f:
        return json.load(f)

def generate_inventory(state_path):
    """从Terraform状态生成Ansible Inventory"""
    state = get_terraform_state(state_path)
    inventory = {
        '_meta': {
            'hostvars': {}
        },
        'all': {
            'children': ['web_servers', 'ungrouped']
        },
        'web_servers': {
            'hosts': []
        },
        'ungrouped': {
            'hosts': []
        }
    }
    
    # 遍历资源
    for resource in state.get('resources', []):
        if resource['type'] == 'aws_instance':
            for instance in resource['instances']:
                public_ip = instance['attributes'].get('public_ip')
                private_ip = instance['attributes'].get('private_ip')
                instance_id = instance['attributes'].get('id')
                tags = instance['attributes'].get('tags', {})
                
                if public_ip:
                    hostname = public_ip
                    inventory['web_servers']['hosts'].append(hostname)
                    inventory['_meta']['hostvars'][hostname] = {
                        'ansible_host': public_ip,
                        'private_ip': private_ip,
                        'instance_id': instance_id,
                        'tags': tags
                    }
    
    return inventory

def main():
    parser = ArgumentParser(description='Ansible Dynamic Inventory for Terraform')
    parser.add_argument('--list', action='store_true', help='List all hosts')
    parser.add_argument('--host', help='Get host details')
    parser.add_argument('--state', default=DEFAULT_STATE_PATH, help='Terraform state file path')
    
    args = parser.parse_args()
    
    inventory = generate_inventory(args.state)
    
    if args.list:
        print(json.dumps(inventory, indent=2))
    elif args.host:
        hostvars = inventory['_meta']['hostvars'].get(args.host, {})
        print(json.dumps(hostvars, indent=2))
    else:
        parser.print_help()

if __name__ == '__main__':
    main()
