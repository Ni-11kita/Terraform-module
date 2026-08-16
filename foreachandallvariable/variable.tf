provider "aws"{
region = "us-east-2"
}
variable "sg_config"{
    default = [
        { port = 80 , protocol = "tcp" , cidr_blocks = ["0.0.0.0/0"]},
        { port = 8080 , protocol = "udp" , cidr_blocks = ["10.0.0.0/16"]},
        { port = 22 , protocol = "ssh" , cidr_blocks = ["10.0.0.0/20"]}
    ]
}

resource "aws_security_group" "mysg"{
    name = "allow_tls"
    description = "allow tls"
    tags = {
        Name = "mysg"
    }


dynamic "ingress"{
    for_each = var.sg_config
    content {
        from_port = ingress.value.port
        to_port = ingress.value.port
        protocol = ingress.value.protocol
        cidr_blocks = ingress.value.cidr_blocks
    }
}
}