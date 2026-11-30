resource "aws_security_group" "rds" {
  name        = "islandxpress-${var.environment_name}-rds-sg"
  description = "Security group for IslandXpress PostgreSQL"
  vpc_id      = module.vpc.vpc_id

  tags = merge(var.tags, { Name = "islandxpress-${var.environment_name}-rds-sg" })
}

resource "aws_db_subnet_group" "islandxpress" {
  name = "islandxpress-${var.environment_name}-db-subnet-group"

  subnet_ids = module.vpc.private_db_subnets_ids

  tags = merge(var.tags, {
    Name = "islandxpress-${var.environment_name}-db-subnet-group"
  })
}

resource "aws_db_instance" "postgres" {
  identifier             = "islandxpress-${var.environment_name}-postgres"
  engine                 = "postgres"
  engine_version         = "17.12"
  instance_class         = "db.t4g.micro"
  allocated_storage      = 20
  storage_type           = "gp3"
  db_subnet_group_name   = aws_db_subnet_group.islandxpress.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  db_name = "postgresdb"
  port    = 5432

  multi_az                    = false
  storage_encrypted           = true
  publicly_accessible         = false
  skip_final_snapshot         = true
  backup_retention_period     = 1
  deletion_protection         = false
  manage_master_user_password = true
  username                    = "ix_admin"

  tags = merge(var.tags, {
    Name = "islandxpress-${var.environment_name}-postgres"
  })
}
