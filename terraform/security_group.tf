resource "aws_security_group" "ansible_sg" {
    name = "ansible-lab-sg"
    description = "allow ssh, http, and infra-vpc traffic for ansible lab"

# allow ssh from anywhere 
ingress {
    description = "ssh access"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}

#allow http so we can view nginx pages in a browser

ingress {
    description = "http web traffic"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}

#allow all traffic between instances sharing this SG

ingress {
    description = "Intra-group communication (control to workers)"
    from_port = 0
    to_port = 0
    protocol = "-1"
    self = true
}

#allow all outbound traffic (needed for apt, dnf, git clone, etc.)

egress {
    description = "allow all outbound internet access"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
}

tags = {
    Name = "ansible-lab-sg"
}

}