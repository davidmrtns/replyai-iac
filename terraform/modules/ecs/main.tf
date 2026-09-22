resource "aws_ecs_cluster" "cluster" {
  name = "${var.project_name}-${terraform.workspace}-${var.cluster_name}-cluster"

  tags = var.tags
}

resource "aws_cloudwatch_log_group" "service" {
  for_each = var.services

  name              = "/ecs/${each.key}"
  retention_in_days = var.log_retention_in_days

  tags = var.tags
}

resource "aws_ecs_task_definition" "service" {
  for_each = var.services

  family = "${aws_ecs_cluster.cluster.name}-${each.key}"

  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  execution_role_arn       = var.execution_role_arn

  cpu    = each.value.cpu
  memory = each.value.memory

  container_definitions = jsonencode([
    merge(
      {
        name      = each.key
        image     = each.value.image
        essential = true

        portMappings = each.value.container_port == null ? [] : [
          {
            containerPort = each.value.container_port
            protocol      = "tcp"
          }
        ]

        environment = [
          for name, value in each.value.environment : {
            name  = name
            value = value
          }
        ]

        logConfiguration = {
          logDriver = "awslogs"
          options = {
            awslogs-group         = aws_cloudwatch_log_group.service[each.key].name
            awslogs-region        = var.aws_region
            awslogs-stream-prefix = "ecs"
          }
        }
      },
      each.value.command == null ? {} : { command = each.value.command }
    )
  ])

  tags = var.tags
}

resource "aws_ecs_service" "service" {
  for_each = var.services

  name            = "${aws_ecs_cluster.cluster.name}-${each.key}"
  cluster         = aws_ecs_cluster.cluster.id
  task_definition = aws_ecs_task_definition.service[each.key].arn

  desired_count = each.value.desired_count

  launch_type = "FARGATE"

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = var.security_group_ids
    assign_public_ip = var.assign_public_ip
  }
}
