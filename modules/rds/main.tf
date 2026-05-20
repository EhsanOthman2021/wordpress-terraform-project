resource "random_id" "suffix" {
  byte_length = 4
}
resource "aws_db_subnet_group" "main" {
  name = "${var.namespace}-db-subnet-group-${random_id.suffix.hex}"
  subnet_ids = var.private_subnet_ids
}

resource "aws_db_instance" "wordpress_db" {
  identifier             = "${var.namespace}-db"
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  db_name                = var.db_name
  username               = var.db_user
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.db_sg_id]

  multi_az            = true
  publicly_accessible = false
  skip_final_snapshot = true

  tags = {
    Name = "${var.namespace}-rds"
  }
}