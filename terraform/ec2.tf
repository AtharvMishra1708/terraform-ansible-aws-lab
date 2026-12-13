#upload your local ssh pub key to AWS
resource "aws_key_pair" "ansible_key" {
    key_name = var.key_name
    public_key = file(pathexpand(var.public_key_path)) #Replaces the ~ shortcut with your full Linux home folder path.
}

#define the 4 servers and their OS + Default SSH username
locals {
    nodes = {
        control-node-ubuntu = {
          ami = data.aws_ami.ubuntu.id
          user = "ubuntu"
          role = "control"
        }
        worker-ubuntu = {
            ami = data.aws_ami.ubuntu.id
            user = "ubuntu"
            role = "worker"
        }
        worker-redhat = {
            ami = data.aws_ami.rhel.id
            user = "ec2-user"
            role = "worker"
        }
        worker-amazon = {
            ami = data.aws_ami.amazon_linux.id
            user = "ec2-user"
            role = "worker"
        }
    }
}

#provision all 4 ec2 instances using for_each 
resource "aws_instance" "ansible_nodes" {
    for_each = local.nodes

    ami = each.value.ami
    instance_type = var.instance_type
    key_name = aws_key_pair.ansible_key.key_name
    vpc_security_group_ids = [aws_security_group.ansible_sg.id]

    tags = {
        Name = each.key
        Role = each.value.role
    }

}

