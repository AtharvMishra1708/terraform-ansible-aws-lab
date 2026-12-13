# generate the main teaching inventory (hosts.ini) using Private IPs

resource "local_file" "ansible_inventory" {
    content = templatefile("${path.module}/inventory.tpl", {
        key_name = var.key_name
        workers = {
            for name, instance in aws_instance.ansible_nodes :
            name => {
                private_ip = instance.private_ip
                user = local.nodes[name].user
            }
            if local.nodes[name].role == "worker"
        }
    })
    filename = "${path.module}/../inventories/dev/hosts.ini"
    file_permission = "0644"
}

#generate the one time bootstrap inventory (bootstrap.ini) using public IP

resource "local_file" "bootstrap_inventory" {
  content = <<-EOF
    [control]
    control-node-ubuntu ansible_host=${aws_instance.ansible_nodes["control-node-ubuntu"].public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=${var.public_key_path == "~/.ssh/terra-key-ansible.pub" ? "~/.ssh/terra-key-ansible" : trimsuffix(var.public_key_path, ".pub")} ansible_ssh_common_args='-o StrictHostKeyChecking=no'
  EOF

  filename = "${path.module}/../inventories/dev/bootstrap.ini"
  file_permission = "0644"
}