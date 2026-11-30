resource "aws_ssm_parameter" "mysql_sg_id" {
  name  = "/${var.project}/${var.environment}/mysql_sg_id"
  type  = "String"
  value = module.mysql_sg.sg_id
}

resource "aws_ssm_parameter" "bastion_sg_id" {
  name  = "/${var.project}/${var.environment}/bastion_sg_id"
  type  = "String"
  value = module.bastion_sg.sg_id
}


resource "aws_ssm_parameter" "web_alb_sg_id" {
  name  = "/${var.project}/${var.environment}/web_alb_sg_id"
  type  = "String"
  value = module.web_alb_sg.sg_id
}

resource "aws_ssm_parameter" "eks_node_group_sg_id" {
  name  = "/${var.project}/${var.environment}/eks_node_group_sg_id"
  type  = "String"
  value = module.eks_node_group_sg.sg_id
}

resource "aws_ssm_parameter" "eks_control_plane_sg_id" {
  name  = "/${var.project}/${var.environment}/eks_control_plane_sg_id"
  type  = "String"
  value = module.eks_control_plane_sg.sg_id
}