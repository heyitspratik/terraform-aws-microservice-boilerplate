# AWS Configuration
aws_region  = "us-east-1"
environment = "staging"

# Service Configuration
service_name = "my-microservice"
container_image = "nginx:latest"  # Replace with your Docker image
container_port  = 80
health_check_path = "/health"

# Compute Resources
cpu    = 512
memory = 1024

# Scaling Configuration
desired_count            = 2
enable_autoscaling       = true
autoscaling_min_capacity = 2
autoscaling_max_capacity = 8

# Network Configuration
vpc_cidr = "10.2.0.0/16"
public_subnet_cidrs = [
  "10.2.1.0/24",
  "10.2.2.0/24"
]
private_subnet_cidrs = [
  "10.2.11.0/24",
  "10.2.12.0/24"
]

# Environment Variables
environment_variables = [
  {
    name  = "ENVIRONMENT"
    value = "staging"
  },
  {
    name  = "LOG_LEVEL"
    value = "info"
  }
]

# Secrets (from AWS Secrets Manager or Parameter Store)
# Example format:
# secrets = [
#   {
#     name      = "DATABASE_PASSWORD"
#     valueFrom = "arn:aws:secretsmanager:us-east-1:123456789012:secret:db-password"
#   }
# ]
secrets = []

# Additional IAM Policy Statements for Task Role
# Example:
# task_role_policy_statements = [
#   {
#     Effect = "Allow"
#     Action = [
#       "s3:GetObject",
#       "s3:PutObject"
#     ]
#     Resource = "arn:aws:s3:::my-bucket/*"
#   }
# ]
task_role_policy_statements = []

# Monitoring
enable_container_insights = true
log_retention_days        = 14

# Debugging
enable_execute_command = true

