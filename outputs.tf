output "instances_info" {
  value = {
    for index, instance in module.ec2_instances : index => {
        name       = var.instance_names[index]
        id         = instance.instance_output.id
        private_ip = instance.instance_output.private_ip
        public_ip  = instance.instance_output.public_ip
    }
  }
}

# output "instances_info" {
#   value = {
#     for index, name in var.instance_names : name => {
#         id         = module.ec2_instances[index].instance_output.id
#         private_ip = module.ec2_instances[index].instance_output.private_ip
#         public_ip  = module.ec2_instances[index].instance_output.public_ip
#     }
#   }
# }