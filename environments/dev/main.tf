# Get availability zones
data "aws_availability_zones" "available" {
  state = "available"
}

# Network Module
module "network" {
  source = "../../modules/network"

  service_name         = var.service_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = slice(data.aws_availability_zones.available.names, 0, 2)
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  container_port       = var.container_port
  health_check_path    = var.health_check_path
  enable_deletion_protection = false
}

# IAM Module
module "iam" {
  source = "../../modules/iam"

  service_name                = var.service_name
  environment                 = var.environment
  aws_region                  = var.aws_region
  task_role_policy_statements = var.task_role_policy_statements
}

# ECS Service Module
module "ecs_service" {
  source = "../../modules/ecs-service"

  service_name              = var.service_name
  environment               = var.environment
  aws_region                = var.aws_region
  container_image           = var.container_image
  container_port            = var.container_port
  cpu                       = var.cpu
  memory                    = var.memory
  desired_count             = var.desired_count
  subnet_ids                = module.network.private_subnet_ids
  security_group_ids        = [module.network.ecs_tasks_security_group_id]
  assign_public_ip          = false
  target_group_arn          = module.network.target_group_arn
  execution_role_arn        = module.iam.execution_role_arn
  task_role_arn             = module.iam.task_role_arn
  environment_variables     = var.environment_variables
  secrets                   = var.secrets
  health_check_path         = var.health_check_path
  enable_container_insights = var.enable_container_insights
  log_retention_days        = var.log_retention_days
  enable_autoscaling        = var.enable_autoscaling
  autoscaling_min_capacity  = var.autoscaling_min_capacity
  autoscaling_max_capacity   = var.autoscaling_max_capacity
  enable_execute_command     = var.enable_execute_command
}

