resource "aws_db_subnet_group" "postgres" {
  name       = "${var.project_name}-${terraform.workspace}-postgres"
  subnet_ids = var.private_subnet_ids

  tags = merge(var.tags, {
    Name = "${var.project_name}-${terraform.workspace}-postgres"
  })
}

resource "aws_db_instance" "postgres" {
  identifier = "${var.project_name}-${terraform.workspace}-postgres"

  engine         = "postgres"
  engine_version = var.engine_version
  instance_class = var.instance_class

  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name  = "postgres"
  username = var.master_username
  password = var.master_password
  port     = 5432

  db_subnet_group_name   = aws_db_subnet_group.postgres.name
  vpc_security_group_ids = [var.security_group_id]

  multi_az                     = var.multi_az
  publicly_accessible          = false
  backup_retention_period      = var.backup_retention_period
  deletion_protection          = var.deletion_protection
  auto_minor_version_upgrade   = true
  apply_immediately            = var.apply_immediately
  skip_final_snapshot          = var.skip_final_snapshot
  final_snapshot_identifier    = var.skip_final_snapshot ? null : "${var.project_name}-${terraform.workspace}-postgres-final"
  copy_tags_to_snapshot        = true

  tags = var.tags
}
