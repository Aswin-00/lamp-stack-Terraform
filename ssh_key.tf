resource "aws_key_pair" "web_key" {
  key_name   = "web-key"
  public_key = file(local.config.ssh_key_path)
  tags = {
    Name       = "Web Key Pair"
    managed_by = "terraform"
    env        = local.config.env
  }
}
