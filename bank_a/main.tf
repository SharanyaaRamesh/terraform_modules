module "ec2_instance" {
  source = "../modules/ec2"

  ami_id                = data.aws_ami.amazon_linux.id
  instance_type         = var.instance_type
  subnet_id             = data.aws_subnets.public.ids[0]
  security_group_id     = aws_security_group.ec2_sg.id
  iam_instance_profile  = aws_iam_instance_profile.ec2_profile.name

  tags = merge(var.common_tags, {
    Name = "${var.project}-ec2"
  })
}