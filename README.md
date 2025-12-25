# Terraform AWS Microservice Boilerplate

A comprehensive Terraform boilerplate for deploying microservices on AWS using ECS (Elastic Container Service) with a modular, environment-based structure.

## Structure

```
terraform-aws-microservice/
├── modules/                     # Reusable building blocks
│   ├── ecs-service/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── iam/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── environments/
│   ├── dev/
│   │   ├── backend.tf           # Remote state (S3 + DynamoDB)
│   │   ├── provider.tf          # Region + account scoped
│   │   ├── main.tf              # Compose modules
│   │   ├── variables.tf
│   │   ├── terraform.tfvars
│   │   └── outputs.tf
│   ├── staging/
│   │   └── ...
│   └── prod/
│       └── ...
└── README.md
```

## Prerequisites

- Terraform >= 1.0
- AWS CLI configured with appropriate credentials
- AWS account with necessary permissions
- S3 bucket and DynamoDB table for remote state (configure in `backend.tf`)

## Modules

### ECS Service Module

Manages ECS service, task definition, and related resources.

**Key Features:**
- ECS cluster and service
- Task definition with container configuration
- Application Load Balancer integration
- Auto-scaling configuration
- CloudWatch logging and Container Insights

### IAM Module

Creates IAM roles and policies for ECS tasks and services.

**Key Features:**
- ECS task execution role (for pulling images, writing logs)
- ECS task role (for application permissions)
- Customizable policy statements

### Network Module

Sets up networking infrastructure for the microservice.

**Key Features:**
- VPC with public and private subnets
- Internet Gateway
- NAT Gateway for private subnet internet access
- Security groups for ALB and ECS tasks
- Application Load Balancer with target group

## Usage

### Setup Remote State

Before using any environment, configure the remote state backend in each environment's `backend.tf`:

```hcl
terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket"
    key            = "microservice/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "your-terraform-state-lock-table"
    encrypt        = true
  }
}
```

### Development Environment

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

### Staging Environment

```bash
cd environments/staging
terraform init
terraform plan
terraform apply
```

### Production Environment

```bash
cd environments/prod
terraform init
terraform plan
terraform apply
```

## Configuration

Edit the `terraform.tfvars` file in each environment directory to customize:

- AWS region
- Service name
- Container image
- CPU and memory allocation
- Desired task count
- Environment variables
- Network CIDR blocks
- Auto-scaling parameters

### Example Configuration

```hcl
# Service Configuration
service_name = "my-microservice"
container_image = "123456789012.dkr.ecr.us-east-1.amazonaws.com/my-app:latest"
container_port  = 8080
health_check_path = "/health"

# Compute Resources
cpu    = 512
memory = 1024

# Scaling Configuration
desired_count            = 2
enable_autoscaling       = true
autoscaling_min_capacity = 2
autoscaling_max_capacity = 10
```

## Variables

### Common Variables

- `aws_region`: AWS region to deploy resources
- `environment`: Environment name (dev, staging, prod)
- `service_name`: Name of the microservice

### ECS Service Variables

- `container_image`: Docker image URI
- `container_port`: Port the container listens on
- `cpu`: CPU units for the task (256, 512, 1024, 2048, 4096)
- `memory`: Memory in MB for the task
- `desired_count`: Desired number of tasks
- `enable_autoscaling`: Enable auto-scaling
- `autoscaling_min_capacity`: Minimum number of tasks
- `autoscaling_max_capacity`: Maximum number of tasks

### Network Variables

- `vpc_cidr`: CIDR block for VPC
- `public_subnet_cidrs`: CIDR blocks for public subnets
- `private_subnet_cidrs`: CIDR blocks for private subnets

## Outputs

Each environment provides outputs:

- `vpc_id`: VPC ID
- `alb_dns_name`: DNS name of the Application Load Balancer
- `alb_arn`: ARN of the Application Load Balancer
- `ecs_cluster_id`: ID of the ECS cluster
- `ecs_service_name`: Name of the ECS service
- `log_group_name`: Name of the CloudWatch log group

## Best Practices

1. **State Management**: Use remote state (S3 + DynamoDB) for all environments
2. **Secrets**: Use AWS Secrets Manager or Parameter Store for sensitive data
3. **Tagging**: All resources are tagged with environment and project name
4. **Multi-Region**: Easily extend to multiple regions by adding new environment directories
5. **Environment Isolation**: Each environment has its own state file and configuration
6. **Backend Configuration**: Configure backend per environment for better isolation

## Remote State Setup

Before initializing Terraform, create:

1. **S3 Bucket** for storing state files:
   ```bash
   aws s3api create-bucket --bucket terraform-state-bucket-dev --region us-east-1
   aws s3api put-bucket-versioning --bucket terraform-state-bucket-dev --versioning-configuration Status=Enabled
   ```

2. **DynamoDB Table** for state locking:
   ```bash
   aws dynamodb create-table \
     --table-name terraform-state-lock-dev \
     --attribute-definitions AttributeName=LockID,AttributeType=S \
     --key-schema AttributeName=LockID,KeyType=HASH \
     --billing-mode PAY_PER_REQUEST \
     --region us-east-1
   ```

## Destroying Resources

```bash
cd environments/<environment>
terraform destroy
```

## Module Structure

Each module follows Terraform best practices:

- `main.tf`: Resource definitions
- `variables.tf`: Input variables
- `outputs.tf`: Output values

This structure makes modules reusable and maintainable across different environments.

## License

This boilerplate is provided as-is for use in your projects.
