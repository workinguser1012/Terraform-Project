cidr         = "10.0.0.0/16"
subnet1_cidr = "10.0.0.0/24"
subnet2_cidr = "10.0.1.0/24"
subnet1_az   = "us-east-1a"
subnet2_az   = "us-east-1b"

sg_name = "web"

ami           = "ami-091138d0f0d41ff90"
instance_type = "t3.micro"


bucket_name = "rage-tf-project-2025"

alb_name          = "myalb"
target_group_name = "myTG"