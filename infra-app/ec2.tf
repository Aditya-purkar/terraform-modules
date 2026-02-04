# key-pair login

resource aws_key_pair my_key {
    key_name = "${var.env}-terra-key-ec2"
    public_key = file ("terrakey-ec2.pub")

}


# aws default vpc

resource aws_default_vpc default {

}

# aws security group

resource aws_security_group my_sec_grp {

     name = "${var.env}-infra-sg"
     vpc_id = aws_default_vpc.default.id

     tags = { Name = "${var.env}-infra-sg"}

     # inbound rules

     ingress {
           from_port = 22
           to_port = 22
           protocol = "tcp"
           cidr_blocks = ["0.0.0.0/0"]
           description = "ssh port open"
         }

     # outbound rule

     egress {
           from_port = 0
           to_port = 0
           protocol = "-1"
           cidr_blocks = ["0.0.0.0/0"]
           description = "all access open"
          }
}


# ec2 instance

resource aws_instance my_instance {

  count = var.instance_count

           key_name = aws_key_pair.my_key.key_name
           security_groups = [aws_security_group.my_sec_grp.name]
           instance_type = var.instance_type
           ami = var.ami_id

           # storage

           root_block_device {
                   volume_size = var.env == "prd" ? 20 : 10
                   volume_type = "gp3"
           }

           tags = {
                Name = var.ec2_instance_name
                Enviroment = var.env
           }
}
