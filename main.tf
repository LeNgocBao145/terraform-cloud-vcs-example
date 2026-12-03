provider "aws" {
  region = var.region
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true
}

data "aws_ami" "ami" {
  most_recent = true
#  owners      = ["099720109477"] # Canonical

  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "ansible_server" {
  ami           = data.aws_ami.ami.id
  instance_type = "t3.micro"

  # Zero-downtime: create the replacement before destroying the old instance
  # when a force-new attribute (like ami) changes.
  lifecycle {
    create_before_destroy = true
  }
}
