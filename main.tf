provider "aws" {
  region = local.config.region
  profile = local.config.profile
}

resource "aws_instance" "web" {
  ami           = local.config.instances.web.ami
  instance_type = local.config.instances.web.instance_type
  subnet_id     = module.vpc.public_subnets[0]
  key_name      = aws_key_pair.web_key.key_name
  associate_public_ip_address = true
  user_data = templatefile("user_data/lambstack.sh", {
    db_host     = aws_instance.db.private_ip
    db_name     = local.config.instances.db.db_name
    db_user     = local.config.instances.db.db_user
    db_password = local.config.instances.db.db_password
  })
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.web_profile.name
  tags = {
    Name       = "Web Instance"
    managed_by = "terraform"
    env        = local.config.env
  }
}

resource "aws_instance" "db" {
  ami           = local.config.instances.db.ami
  instance_type = local.config.instances.db.instance_type
  subnet_id     = module.vpc.private_subnets[0] 
  key_name      = aws_key_pair.web_key.key_name
  user_data = templatefile("user_data/db.sh", {
    db_root_password = "RootPass123!" # Ideally this should also be in config or secret
    db_name          = local.config.instances.db.db_name
    db_user          = local.config.instances.db.db_user
    db_password      = local.config.instances.db.db_password
  })
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  tags = {
    Name       = "DB Instance"
    managed_by = "terraform"
    env        = local.config.env
  }
}

resource "aws_ebs_volume" "db_vol" {
  availability_zone = aws_instance.db.availability_zone
  size              = 120
  tags = {
    Name       = "DB Extra Vol"
    managed_by = "terraform"
    env        = local.config.env
  }
}


# Attach volume to DB instance
resource "aws_volume_attachment" "db_attach" {
  device_name = "/dev/xvdf" # typical for Linux
  volume_id   = aws_ebs_volume.db_vol.id
  instance_id = aws_instance.db.id
  force_detach = true
}


resource "aws_s3_bucket" "web_bucket" {
  bucket_prefix = "web-bucket-"
  force_destroy = true
  tags = {
    managed_by = "terraform"
    env        = local.config.env
  }
}
