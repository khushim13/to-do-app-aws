
#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/azure-terraform"

PUBLIC_IP=$(terraform -chdir="$TERRAFORM_DIR" output -raw public_ip)

if [ -z "$PUBLIC_IP" ]; then
    echo "Error: Could not retrieve Azure VM public IP."
    exit 1
fi

cat > "$PROJECT_DIR/ansible/inventory.ini" <<EOF
[azure]
todo-vm ansible_host=$PUBLIC_IP ansible_user=azureuser ansible_ssh_private_key_file=~/.ssh/id_rsa ansible_ssh_common_args='-o StrictHostKeyChecking=accept-new'

[azure:vars]
ansible_python_interpreter=/usr/bin/python3
EOF

echo "Ansible inventory updated successfully."
echo "Azure VM IP: $PUBLIC_IP"
