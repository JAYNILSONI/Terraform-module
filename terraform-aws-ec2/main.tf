resource "aws_instance" "main" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = merge(
    {
      Name        = var.name
      Environment = var.environment
    },
    var.tags
  )
}
