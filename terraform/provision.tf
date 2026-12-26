# 1. Dynamically generate Ansible inventory from Terraform outputs
resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content  = <<-EOT
    [backends]
    %{for ip in aws_instance.backend[*].public_ip~}
    ${ip} ansible_user=ubuntu ansible_ssh_private_key_file=${var.private_key_path}
    %{endfor~}

    [loadbalancer]
    ${aws_instance.frontend_lb.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=${var.private_key_path}

    [all:vars]
    ansible_ssh_common_args='-o StrictHostKeyChecking=no'
  EOT
}

# 2. Wait for SSH and automatically run Ansible inside WSL Ubuntu
resource "null_resource" "run_ansible" {
  depends_on = [local_file.ansible_inventory, aws_instance.backend, aws_instance.frontend_lb]

  triggers = {
    always_run = timestamp()
  }

  provisioner "local-exec" {
    interpreter = ["bash", "-c"]
    command     = <<-EOT
      echo "Waiting 30 seconds for EC2 SSH services to initialize..."
      sleep 30
      wsl -e bash -c "cd ../ansible && ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i inventory.ini playbook.yml --extra-vars \"backend_ips='${join(",", aws_instance.backend[*].private_ip)}'\""
    EOT
  }
}
