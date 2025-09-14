module "jeanvpc" {
  source   = "./modules/networking"
  vpc_cidr = "10.200.0.0/16"
  pub_cidrs = ["10.200.0.0/24", "10.200.1.0/24"] 
  pri_cidrs = ["10.200.2.0/24", "10.200.3.0/24"] 
}

module "myec2" {
    source = "./modules/ec2"
    ami_id = "ami-00ca32bbc84273381"
    subnet_id = module.jeanvpc.pub_sub_ids[0]
}