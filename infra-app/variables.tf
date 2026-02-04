variable "bucket_name" {
          description = "this is the s3 bucket name"
          type = string
}



variable "env" {
          description = "this is the enviroment"
          type = string
}


variable "hash_key" {
          description = "this is the enviroment"
          type = string
}


variable "ec2_instance_name" {
          description = "this is ec2 instance name"
          type = string
}


variable "ami_id" {
          description = "this is ami id"
          type = string
}


variable "instance_type" {
          description = "this is ec2 instance type"
          type = string
}

variable "instance_count" {
          description = "this is no.of ec2 instances"
          type = number
}

