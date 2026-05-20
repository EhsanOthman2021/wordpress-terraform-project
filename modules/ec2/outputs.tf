output "instance_id" {
  value = aws_instance.web.id
}

output "public_ip" {
  value = aws_instance.web.public_ip
}

output "availability_zone" {
  value = aws_instance.web.availability_zone
}