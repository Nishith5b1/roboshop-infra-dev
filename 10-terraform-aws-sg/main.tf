module sg {
    source = "git::https://github.com/Nishith5b1/terraform-aws-sg.git?ref=main"
    #"git::https://github.com/Nishith5b1/terraform-vpc-real.git?ref=main"
    count = length(var.sg_names)
    environment= var.environment
    project_name= var.project_name
    sg_name = var.sg_names[count.index]
    sg_description = "created security group for ${var.sg_names[count.index]}"
    vpc_id = local.vpc_id

}