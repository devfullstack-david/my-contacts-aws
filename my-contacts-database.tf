resource "aws_db_subnet_group" "my-contacts-db-subnet-group" {
  name = "my-contacts-db-subnet-group"
  subnet_ids = [
    aws_subnet.my-contacts-subnet-one.id,
    aws_subnet.my-contacts-subnet-two.id,
  ]

  tags = {
    Name = "My Contacts DB Subnet Group"
  }
}

resource "aws_db_instance" "my-contacts-postgres" {
  identifier            = "my-contacts-postgres"
  engine                = "postgres"
  engine_version        = "16"
  instance_class        = "db.t3.micro"
  allocated_storage     = 20
  max_allocated_storage = 100

  db_name  = "postgres"
  username = "mycontacts"
  password = "1234mycontacts"

  db_subnet_group_name   = aws_db_subnet_group.my-contacts-db-subnet-group.name
  vpc_security_group_ids = [aws_security_group.my-contacts-sg.id]

  skip_final_snapshot = true
  publicly_accessible = false

  tags = {
    Name = "my-contacts-postgres"
  }
}

output "postgres_endpoint" {
  value       = aws_db_instance.my-contacts-postgres.endpoint
  description = "The endpoint of the postgres database"
}