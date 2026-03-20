module "ec2_instances" {
  source = "../terraform-aws-instance"
  count  = length(var.instance_names)
  project = var.project_name
  environment = var.environment
  instances = var.instance_names
  ami_id = data.aws_ami.devopsredhat.id
  region = var.region
  instance_type = var.instance_type
  sg_ids = var.sg_ids
  tags = {
    Name = "${var.instance_names[count.index]}-${var.environment}" #catalogue-dev, mongodb-dev
    Environment = var.environment
  }
}