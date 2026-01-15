resource "aws_iam_role" "web_role" {
  name = "web_instance_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
  tags = {
    managed_by = "terraform"
    env        = local.config.env
  }
}

resource "aws_iam_instance_profile" "web_profile" {
  name = "web_instance_profile"
  role = aws_iam_role.web_role.name
  tags = {
    managed_by = "terraform"
    env        = local.config.env
  }
}

resource "aws_iam_role_policy" "web_s3_policy" {
  name = "web_s3_policy"
  role = aws_iam_role.web_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:PutObject"
        ]
        Effect = "Allow"
        Resource = [
          aws_s3_bucket.web_bucket.arn,
          "${aws_s3_bucket.web_bucket.arn}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "web_ssm_policy" {
  role       = aws_iam_role.web_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
