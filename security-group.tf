resource "aws_security_group" "default" {
  name        = "${var.cluster_name}-${var.name}"
  description = "${var.name} runs: outbound only"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
