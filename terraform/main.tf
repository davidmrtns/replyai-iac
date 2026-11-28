module "network" {
  source = "./modules/network"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
  tags         = var.tags
}

module "rds" {
  source = "./modules/rds"

  project_name      = var.project_name
  private_subnet_ids = module.network.private_subnet_ids
  security_group_id  = module.network.rds_security_group_id
  master_username    = var.rds_master_username
  master_password    = var.rds_master_password

  tags = var.tags
}

resource "postgresql_database" "evolutionapi" {
  name     = "evolutionapi"
  owner    = var.rds_master_username
  encoding = "UTF8"

  depends_on = [module.rds]
}

module "ecs" {
  source = "./modules/ecs"

  depends_on = [postgresql_database.evolutionapi]

  project_name       = var.project_name
  cluster_name       = "main"
  aws_region         = var.aws_region
  execution_role_arn = var.ecs_execution_role_arn
  private_subnet_ids = module.network.private_subnet_ids
  security_group_ids = [module.network.ecs_security_group_id]

  services = {
    evolution-api = {
      image          = var.evolution_api_image
      cpu            = 512
      memory         = 1024
      desired_count  = 1
      container_port = 8080
      environment = {
        DATABASE_CONNECTION_URI = "postgresql://${urlencode(var.rds_master_username)}:${urlencode(var.rds_master_password)}@${module.rds.address}:${module.rds.port}/evolutionapi?schema=public"
        REDIS_URL                = var.redis_url
      }
    }

    replyai-api = {
      image          = var.replyai_api_image
      cpu            = 512
      memory         = 1024
      desired_count  = 1
      container_port = 8000
      environment = merge(
        var.replyai_api_environment,
        {
          APP_MODE     = "api"
          DATABASE_URL = "postgresql://${urlencode(var.rds_master_username)}:${urlencode(var.rds_master_password)}@${module.rds.address}:${module.rds.port}/postgres"
          REDIS_URL    = var.redis_url
        }
      )
    }

    replyai-worker = {
      image         = var.replyai_api_image
      cpu            = 512
      memory         = 1024
      desired_count = 1
      environment = merge(
        var.replyai_api_environment,
        {
          APP_MODE     = "worker"
          DATABASE_URL = "postgresql://${urlencode(var.rds_master_username)}:${urlencode(var.rds_master_password)}@${module.rds.address}:${module.rds.port}/postgres"
          REDIS_URL    = var.redis_url
        }
      )
    }
  }

  tags = var.tags
}
