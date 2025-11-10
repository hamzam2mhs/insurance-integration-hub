output "claims_table_name" {
  value = aws_dynamodb_table.claims.name
}
output "claims_event_bus_name" {
  value = aws_cloudwatch_event_bus.claims_bus.name
}

