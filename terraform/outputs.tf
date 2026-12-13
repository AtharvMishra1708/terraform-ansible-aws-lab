output "control_node_public_ip" {
    description = "Public IP address of the ansible control node"
    value = aws_instance.ansible_nodes["control-node-ubuntu"].public_ip

}

output "all_nodes_public_ips" {
    description = "public ip addressess of all 4 ec2 instances"
    value = {
        for name, instance in aws_instance.ansible_nodes :
        name => instance.public_ip
    }
}

output "all_nodes_private_ips" {
    description = "Private IP addresses of all 4 ec2 instances"
    value = {
        for name, instance in aws_instance.ansible_nodes :
        name => instance.private_ip
    }
}

output "ssh_command_control_node" {
    description = "Ready-to-run ssh command to connect to control node"
    value = "ssh -i ~/.ssh/${var.key_name} ubuntu@${aws_instance.ansible_nodes["control-node-ubuntu"].public_ip}"
}