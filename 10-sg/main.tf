# module "catalogue" {
#   source = "git::https://github.com/terraform-aws-modules/terraform-aws-security-group.git"
#   name = "${local.common_name_suffix}-catalogue"
#   description = "Security group for catalogue with custom ports open within VPC, egress all traffic"
#   vpc_id  = data.aws_ssm_parameter.vpc_id.value
#   use_name_prefix  =  false

# }

module "sg" {
  count = length(var.sg_name)
  source = "git::https://github.com/srinidevopsdev-lab/terraform-aws-sg.git?ref=main"
  project_name = var.project_name
  environment = var.environment
  sg_name = var.sg_name[count.index]
  sg_description = "created for ${var.sg_name[count.index]}"
  vpc_id = local.vpc_id 
}

# resource "aws_security_group_ingress_rule" "frontend_frontend_alb" {
#   type              = "ingress"
#   security_group_id = module.sg[9].sg_id  # frontend SG ID
#   source_security_group_id = module.sg[11].sg_id  # frontend ALB SG ID
#   from_port   = 80
#   protocol = "tcp"
#   to_port     = 80
# }