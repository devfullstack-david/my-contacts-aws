data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

resource "aws_key_pair" "my-contacts-key" {
  key_name   = "my-contacts-key"
  public_key = file("./key.txt.pub")
}

resource "aws_instance" "my-contacts-api" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.my-contacts-subnet-one.id
  vpc_security_group_ids      = [aws_security_group.my-contacts-sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.my-contacts-key.key_name

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get upgrade -y
              curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
              apt-get install -y nodejs

              npm install -g pm2

              mkdir -p /home/ubuntu/my-contacts-api
              cd /home/ubuntu/my-contacts-api
              git clone https://github.com/devfullstack-david/my-contacts-api.git
              cd my-contacts-api

              cat <<EOT  >> .env
              PORT=3001
              NODE_ENV=production
              DB_HOST=${aws_db_instance.my-contacts-postgres.address}
              DB_USER=${aws_db_instance.my-contacts-postgres.username}
              DB_PASSWORD=1234mycontacts
              DB_NAME=${aws_db_instance.my-contacts-postgres.db_name}
              DB_PORT=5432
              JWT_SECRET=supersecretjwtkey123!
              EOT

              npm install
              pm2 start src/server.js --name "my-contacts-api"
              pm2 startup systemd
            EOF

  tags = {
    Name = "my-contacts-api"
  }
}

output "my-contacts-api-public-ip" {
  value       = aws_instance.my-contacts-api.public_ip
  description = "Public IP of API to access in browser"
}