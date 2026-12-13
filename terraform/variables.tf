variable "aws_region" {
    description = "AWS region to deploy the Ansible lab infra"
    type = string
    default = "ap-south-1"
}


variable "instance_type" {
    description = "EC2 instance size (free-tier eligible)"
    type = string
    default = "t3.micro"
}

variable "key_name" {
    description = "Name of the AWS EC2 Key Pair"
    type = string
    default = "terra-key-ansible"
}

variable "public_key_path" {
    description = "path to your local ssh pub key file"
    type = string
    default = "~/.ssh/terra-key-ansible.pub"
}

#Automatically fetch the latest official AMIs in the chosen region

data "aws_ami" "ubuntu" {
    most_recent = true
    owners = ["099720109477"] #canonical

    filter {
        name = "name"
        values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
    }
}

data "aws_ami" "rhel" {
    most_recent = true
    owners = ["309956199498"] # Red Hat

    filter {
        name = "name"
        values = ["RHEL-9.*_HVM-*-x86_64-*"]
    }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}