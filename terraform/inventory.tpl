[control]
control-node-ubuntu ansible_connection=local

[workers]
%{ for name, node in workers ~}
${name} ansible_host=${node.private_ip} ansible_user=${node.user}
%{ endfor ~}

[ubuntu]
control-node-ubuntu ansible_connection=local
worker-ubuntu ansible_host=${workers["worker-ubuntu"].private_ip} ansible_user=ubuntu

[redhat]
worker-redhat ansible_host=${workers["worker-redhat"].private_ip} ansible_user=ec2-user

[amazon]
worker-amazon ansible_host=${workers["worker-amazon"].private_ip} ansible_user=ec2-user

[workers:vars]
ansible_ssh_private_key_file=~/.ssh/${key_name}
ansible_ssh_common_args='-o StrictHostKeyChecking=no'