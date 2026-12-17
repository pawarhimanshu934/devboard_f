#Create Secret in AWS Secrets Manager
resource "aws_secretsmanager_secret" "secret" {
  name                    = var.secret_name
  description             = "Secret for devboard/postgres which is getting stored in Secret Manager"
  recovery_window_in_days = 0
  # 0 = delete now. The 30-day default blocks recreating this secret for a month after destroy.

}
