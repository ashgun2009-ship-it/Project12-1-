resource "aws_iam_policy" "custom_policy" {
  name        = "cmtr-o3e0v1ec-iam-policy"
  description = "Custom role with limited permissions"
  path        = "/"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["ec2:*", "s3:*"]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}