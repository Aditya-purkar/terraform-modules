
# module for dev env

module "dev-infra" {
  
   source = "./infra-app"
   env = "dev"
   bucket_name = "a-dev-infra-bucket"
   instance_count = 1
   instance_type = "t3.small"
   ec2_instance_name = "dev-ec2"
   ami_id = "ami-019715e0d74f695be"
   hash_key = "myID"
}


# prd infra


module "prd-infra" {

   source = "./infra-app"
   env = "prd"
   bucket_name = "a-prd-infra-bucket"
   instance_count = 1
   instance_type = "t3.small"
   ec2_instance_name = "prd-ec2"
   ami_id = "ami-019715e0d74f695be"
   hash_key = "myID"
}


# stg infra

module "stg-infra" {

   source = "./infra-app"
   env = "stg"
   bucket_name = "a-stg-infra-bucket"
   instance_count = 1
   instance_type = "t3.small"
   ec2_instance_name = "stg-ec2"
   ami_id = "ami-019715e0d74f695be"
   hash_key = "myID"
}
