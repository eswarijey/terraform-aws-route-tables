output "public_id" {
  description = "Public route table ID."
  value       = aws_route_table.public.id
}
output "private_app_id" {
  description = "Application route table ID used for the NAT route."
  value       = aws_route_table.private_app.id
}
output "isolated_data_id" {
  description = "Local-only table ID, also the VPC main table."
  value       = aws_route_table.isolated_data.id
}
