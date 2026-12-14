output "launch_template_id" {
  value = aws_launch_template.my_template.id
}

output "launch_template_latest_version" {
  value = aws_launch_template.my_template.latest_version
}