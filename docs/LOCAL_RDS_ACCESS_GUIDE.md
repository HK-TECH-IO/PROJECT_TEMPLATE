# Local Access to AWS RDS PostgreSQL

This guide explains how to connect your local development environment to the AWS RDS database.

## Current RDS Configuration

- **Endpoint**: `locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com`
- **Port**: `5432`
- **Database**: `locum_production_db`
- **Schema**: `locum_production`
- **Username**: `locum_production_user`
- **Password**: `QI5kvAlCs0gIswUFBWN5LrwHN`
- **Public Access**: Currently DISABLED
- **Security Group**: `sg-0e3fdb001991a461d`

---

## Option 1: Enable Public Access (Recommended for Development) ⚡

### Step 1: Get Your Public IP

```bash
curl https://checkip.amazonaws.com
```

### Step 2: Update RDS Security Group

```bash
# Get your IP
MY_IP=$(curl -s https://checkip.amazonaws.com)

# Add your IP to RDS security group
aws ec2 authorize-security-group-ingress \
  --group-id sg-0e3fdb001991a461d \
  --protocol tcp \
  --port 5432 \
  --cidr ${MY_IP}/32 \
  --region us-east-1 \
  --profile cli-rds-admin \
  --description "Local development access"
```

### Step 3: Enable Public Accessibility

```bash
aws rds modify-db-instance \
  --db-instance-identifier locum-production-dev-db \
  --publicly-accessible \
  --apply-immediately \
  --region us-east-1 \
  --profile cli-rds-admin
```

**Note**: This change takes ~3-5 minutes to apply.

### Step 4: Test Connection

```bash
psql -h locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com \
     -p 5432 \
     -U locum_production_user \
     -d locum_production_db

# Password: QI5kvAlCs0gIswUFBWN5LrwHN
```

### Step 5: Update Local Backend Configuration

Update your `backend/src/main/resources/application.yml` or set environment variables:

```bash
# Option A: Environment variables (recommended)
export DB_URL="jdbc:postgresql://locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com:5432/locum_production_db?currentSchema=locum_production"
export DB_USERNAME="locum_production_user"
export DB_PASSWORD="QI5kvAlCs0gIswUFBWN5LrwHN"

# Then run your Spring Boot app
cd backend
./mvnw spring-boot:run
```

```bash
# Option B: Create application-aws.yml profile
# See below for the file content
cd backend
./mvnw spring-boot:run -Dspring-boot.run.profiles=aws
```

---

## Option 2: SSH Tunnel via Bastion Host 🔒

If you have a bastion host in the same VPC:

```bash
# Create SSH tunnel
ssh -i ~/.ssh/your-key.pem -L 5433:locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com:5432 ec2-user@<bastion-host-ip>

# In another terminal, connect via localhost
psql -h localhost -p 5433 -U locum_production_user -d locum_production_db
```

---

## Option 3: AWS Systems Manager Session Manager 🔐

Most secure option using AWS SSM:

```bash
# Port forward through SSM (requires EC2 instance with SSM agent in same VPC)
aws ssm start-session \
  --target <instance-id> \
  --document-name AWS-StartPortForwardingSessionToRemoteHost \
  --parameters '{"portNumber":["5432"],"localPortNumber":["5433"],"host":["locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com"]}' \
  --region us-east-1 \
  --profile cli-rds-admin

# Then connect via localhost
psql -h localhost -p 5433 -U locum_production_user -d locum_production_db
```

---

## Spring Boot Profile for AWS RDS

Create `backend/src/main/resources/application-aws.yml`:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com:5432/locum_production_db?currentSchema=locum_production
    username: locum_production_user
    password: QI5kvAlCs0gIswUFBWN5LrwHN
```

Then run:
```bash
./mvnw spring-boot:run -Dspring-boot.run.profiles=aws
```

---

## Quick Setup Script

See `setup-local-rds-access.sh` for an automated setup script.

---

## Security Considerations

⚠️ **Important**:
- Only enable public access for development databases
- Always restrict access to specific IP addresses (not 0.0.0.0/0)
- Remove access when not actively developing
- Consider using Option 3 (SSM) for production access

### To Remove Public Access Later

```bash
# Disable public access
aws rds modify-db-instance \
  --db-instance-identifier locum-production-dev-db \
  --no-publicly-accessible \
  --apply-immediately \
  --region us-east-1 \
  --profile cli-rds-admin

# Remove your IP from security group
aws ec2 revoke-security-group-ingress \
  --group-id sg-0e3fdb001991a461d \
  --protocol tcp \
  --port 5432 \
  --cidr $(curl -s https://checkip.amazonaws.com)/32 \
  --region us-east-1 \
  --profile cli-rds-admin
```

---

## Troubleshooting

### Connection Timeout
- Verify security group allows your IP
- Check if public access is enabled
- Verify VPC route tables

### Authentication Failed
- Double-check username and password
- Ensure using correct database name

### SSL/TLS Errors
Add `?sslmode=require` to connection string:
```
jdbc:postgresql://...?currentSchema=locum_production&sslmode=require
```

---

## Database GUI Tools

### DBeaver
1. Create new PostgreSQL connection
2. Host: `locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com`
3. Port: `5432`
4. Database: `locum_production_db`
5. Username: `locum_production_user`
6. Password: `QI5kvAlCs0gIswUFBWN5LrwHN`
7. Database → Schema: `locum_production`

### pgAdmin
1. Add New Server
2. Connection tab:
   - Host: `locum-production-dev-db.c87ac4auknqy.us-east-1.rds.amazonaws.com`
   - Port: `5432`
   - Database: `locum_production_db`
   - Username: `locum_production_user`
   - Password: `QI5kvAlCs0gIswUFBWN5LrwHN`

---

**Last Updated**: November 21, 2025

