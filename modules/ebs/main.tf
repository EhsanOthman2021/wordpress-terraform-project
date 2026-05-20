resource "aws_ebs_volume" "wordpress_ebs" {
  availability_zone = var.availability_zone
  size              = var.ebs_size

  tags = {
    Name = "${var.namespace}-ebs"
  }
}

resource "aws_volume_attachment" "ebs_attach" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.wordpress_ebs.id
  instance_id = var.instance_id
}