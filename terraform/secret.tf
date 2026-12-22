#Create Secret in AWS Secrets Manager
resource "aws_secretsmanager_secret" "secret" {
  name                    = var.secret_name
  description             = "Secret for devboard/postgres which is getting stored in Secret Manager"
  recovery_window_in_days = 0
  # 0 = delete now. The 30-day default blocks recreating this secret for a month after destroy.

}

# Terraform creates the secret container, not the password

# how to set password during run time, execute below once infra is created
# generates a random 32-byte password represented as hexadecimal characters.

# PGPASS=$(openssl rand -hex 32)
# aws secretsmanager put-secret-value \
#   --secret-id devboard/postgres \
#   --region us-west-2 \
#   --secret-string "$(jq -nc --arg p "$PGPASS" \
#       '{username:"devboard", password:$p, dbname:"devboard"}')"
