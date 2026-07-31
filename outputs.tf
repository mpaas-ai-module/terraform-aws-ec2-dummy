# Producer outputs for DAG wiring (mpaas-ai-module migration).
# Exposes the arn / id / name / connection attributes that peer modules
# consume, so module_catalog.go can wire module.<label>.<output>.

output "web_server_id" {
  value = { for k, v in aws_instance.web-server : k => v.id }
}
output "web_server_arn" {
  value = { for k, v in aws_instance.web-server : k => v.arn }
}
output "web_server_private_ip" {
  value = { for k, v in aws_instance.web-server : k => v.private_ip }
}
output "secret_key_arn" {
  value = aws_secretsmanager_secret.secret_key.arn
}
output "secret_key_name" {
  value = aws_secretsmanager_secret.secret_key.name
}
