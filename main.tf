
resource "aws_instance" "example" {
  ami           = "ami-0b371e9137cb26847" # Replace with a valid AMI ID
  instance_type = "t2.micro"              # Change to your desired instance type
  monitoring = false
  
  tags = {
    Name = "MyEC2InstanceAmrendra"
  }

}
  


/*

resource "aws_ebs_volume" "myvolume" {
  availability_zone = "us-east-1d"
  size              = 20
}


resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdh"
  volume_id   = "vol-0a5b14bf685832f3d"
  instance_id ="i-0a36c0f088958bfb0"
}


resource "aws_s3_bucket" "mybucket" {
  bucket = "amrendraaws"
}

resource "aws_subnet" "mysubnet" {
  vpc_id            = "vpc-09ade65361bd92eaf"
  cidr_block        = "172.31.96.0/24"
  availability_zone = "us-east-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet"
  }
}

resource "aws_security_group" "my_sg" {
  name   = "terraform-sg"
  vpc_id = "vpc-09ade65361bd92eaf"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["98.88.26.74/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "My-SG-Amrendra"
  }
}

resource "aws_instance" "myserver" {
  ami           = "ami-0b371e9137cb26847"
  instance_type = "t2.micro"

  subnet_id = "subnet-026ce6d31b98c3d1f"
  vpc_security_group_ids =  ["sg-09c059299d8d04139"]

  tags = {
    Name = "MyServer"
  }
}


variable "servers" {
  default = {
    web  = "t2.micro"
    app  = "t2.small"
    db   = "t2.micro"
    dev  = "t3.medium"
    test = "t2.micro"
  }
}

resource "aws_instance" "Amrendra" {

  for_each = var.servers

  ami           = "ami-0b371e9137cb26847"
  instance_type = each.value

  tags = {
    Name = each.key
  }
}
*/