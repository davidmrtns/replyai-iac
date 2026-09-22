module "ecs" {
  source = "./modules/ecs"

  project_name       = var.project_name
  cluster_name       = "main"
  aws_region         = var.aws_region
  execution_role_arn = var.ecs_execution_role_arn
  private_subnet_ids = var.private_subnet_ids
  security_group_ids = var.ecs_security_group_ids

  services = {
    evolution-api = {
      image          = var.evolution_api_image
      cpu            = 512
      memory         = 1024
      desired_count  = 1
      container_port = 8080
      environment = {
        DATABASE_CONNECTION_URI = var.evolution_database_connection_uri
        REDIS_URL               = var.redis_url
      }
    }

    replyai-api = {
      image          = var.replyai_api_image
      cpu            = 512
      memory         = 1024
      desired_count  = 1
      container_port = 8000
      environment = {
        APP_MODE     = "api"
        DATABASE_URL = var.replyai_database_url
        REDIS_URL    = var.redis_url
      }
    }

    replyai-worker = {
      image         = var.replyai_api_image
      cpu            = 512
      memory         = 1024
      desired_count = 1
      environment = {
        APP_MODE = "worker"
      }
    }
  }

  tags = var.tags
}
