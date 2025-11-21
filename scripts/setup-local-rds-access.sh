#!/bin/bash

# Setup Local RDS Access Script
# This script enables your local machine to connect to AWS RDS PostgreSQL

set -e

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
RDS_INSTANCE="locum-production-dev-db"
RDS_SECURITY_GROUP="sg-0e3fdb001991a461d"
AWS_REGION="us-east-1"
AWS_PROFILE="cli-rds-admin"
DB_PORT="5432"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  AWS RDS Local Access Setup${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Step 1: Get public IP
echo -e "${YELLOW}Step 1: Getting your public IP address...${NC}"
MY_IP=$(curl -s https://checkip.amazonaws.com)
if [ -z "$MY_IP" ]; then
    echo -e "${RED}❌ Failed to get public IP address${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Your public IP: $MY_IP${NC}"
echo ""

# Step 2: Check if rule already exists
echo -e "${YELLOW}Step 2: Checking security group rules...${NC}"
EXISTING_RULE=$(aws ec2 describe-security-groups \
    --group-ids $RDS_SECURITY_GROUP \
    --region $AWS_REGION \
    --profile $AWS_PROFILE \
    --query "SecurityGroups[0].IpPermissions[?ToPort==\`$DB_PORT\`].IpRanges[?CidrIp==\`${MY_IP}/32\`]" \
    --output text 2>/dev/null || echo "")

if [ -n "$EXISTING_RULE" ]; then
    echo -e "${GREEN}✅ Your IP is already authorized${NC}"
else
    echo -e "${YELLOW}Adding your IP to security group...${NC}"
    aws ec2 authorize-security-group-ingress \
        --group-id $RDS_SECURITY_GROUP \
        --protocol tcp \
        --port $DB_PORT \
        --cidr ${MY_IP}/32 \
        --region $AWS_REGION \
        --profile $AWS_PROFILE 2>&1

    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ IP address authorized in security group${NC}"
    else
        echo -e "${YELLOW}⚠️  Rule may already exist or insufficient permissions${NC}"
    fi
fi
echo ""

# Step 3: Check and enable public accessibility
echo -e "${YELLOW}Step 3: Checking RDS public accessibility...${NC}"
IS_PUBLIC=$(aws rds describe-db-instances \
    --db-instance-identifier $RDS_INSTANCE \
    --region $AWS_REGION \
    --profile $AWS_PROFILE \
    --query 'DBInstances[0].PubliclyAccessible' \
    --output text)

if [ "$IS_PUBLIC" == "True" ]; then
    echo -e "${GREEN}✅ RDS instance is publicly accessible${NC}"
else
    echo -e "${YELLOW}Enabling public accessibility...${NC}"
    aws rds modify-db-instance \
        --db-instance-identifier $RDS_INSTANCE \
        --publicly-accessible \
        --apply-immediately \
        --region $AWS_REGION \
        --profile $AWS_PROFILE \
        > /dev/null
    echo -e "${GREEN}✅ Public accessibility enabled (will take 3-5 minutes to apply)${NC}"
    echo -e "${YELLOW}⏳ Waiting for modification to complete...${NC}"

    # Wait for modification to complete
    aws rds wait db-instance-available \
        --db-instance-identifier $RDS_INSTANCE \
        --region $AWS_REGION \
        --profile $AWS_PROFILE

    echo -e "${GREEN}✅ RDS instance is now available${NC}"
fi
echo ""

# Step 4: Get RDS endpoint
echo -e "${YELLOW}Step 4: Getting RDS endpoint...${NC}"
RDS_ENDPOINT=$(aws rds describe-db-instances \
    --db-instance-identifier $RDS_INSTANCE \
    --region $AWS_REGION \
    --profile $AWS_PROFILE \
    --query 'DBInstances[0].Endpoint.Address' \
    --output text)
echo -e "${GREEN}✅ Endpoint: $RDS_ENDPOINT${NC}"
echo ""

# Step 5: Test connection
echo -e "${YELLOW}Step 5: Testing connection...${NC}"
echo -e "${BLUE}Connection details:${NC}"
echo -e "  Host:     ${GREEN}$RDS_ENDPOINT${NC}"
echo -e "  Port:     ${GREEN}$DB_PORT${NC}"
echo -e "  Database: ${GREEN}locum_production_db${NC}"
echo -e "  Schema:   ${GREEN}locum_production${NC}"
echo -e "  Username: ${GREEN}locum_production_user${NC}"
echo -e "  Password: ${GREEN}QI5kvAlCs0gIswUFBWN5LrwHN${NC}"
echo ""

# Check if psql is installed
if command -v psql &> /dev/null; then
    echo -e "${YELLOW}Testing PostgreSQL connection...${NC}"
    PGPASSWORD="QI5kvAlCs0gIswUFBWN5LrwHN" psql \
        -h $RDS_ENDPOINT \
        -p $DB_PORT \
        -U locum_production_user \
        -d locum_production_db \
        -c "SELECT version();" \
        2>/dev/null

    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Connection successful!${NC}"
    else
        echo -e "${YELLOW}⚠️  Connection test failed. This might be because:${NC}"
        echo -e "   - RDS is still applying changes (wait a few minutes)"
        echo -e "   - Network routing issue${NC}"
        echo -e "   - Try the connection manually${NC}"
    fi
else
    echo -e "${YELLOW}⚠️  psql not found. Install PostgreSQL client to test connection.${NC}"
fi
echo ""

# Step 6: Create Spring Boot profile
echo -e "${YELLOW}Step 6: Creating Spring Boot AWS profile...${NC}"
cat > backend/src/main/resources/application-aws.yml << EOF
spring:
  datasource:
    url: jdbc:postgresql://${RDS_ENDPOINT}:${DB_PORT}/locum_production_db?currentSchema=locum_production
    username: locum_production_user
    password: QI5kvAlCs0gIswUFBWN5LrwHN
    driver-class-name: org.postgresql.Driver
EOF
echo -e "${GREEN}✅ Created backend/src/main/resources/application-aws.yml${NC}"
echo ""

# Summary
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Setup Complete! 🎉${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${GREEN}You can now connect to AWS RDS:${NC}"
echo ""
echo -e "${YELLOW}Option 1: Using psql${NC}"
echo -e "  ${BLUE}psql -h $RDS_ENDPOINT -p $DB_PORT -U locum_production_user -d locum_production_db${NC}"
echo ""
echo -e "${YELLOW}Option 2: Using Spring Boot${NC}"
echo -e "  ${BLUE}cd backend${NC}"
echo -e "  ${BLUE}./mvnw spring-boot:run -Dspring-boot.run.profiles=aws${NC}"
echo ""
echo -e "${YELLOW}Option 3: Using environment variables${NC}"
echo -e "  ${BLUE}export DB_URL=\"jdbc:postgresql://${RDS_ENDPOINT}:${DB_PORT}/locum_production_db?currentSchema=locum_production\"${NC}"
echo -e "  ${BLUE}export DB_USERNAME=\"locum_production_user\"${NC}"
echo -e "  ${BLUE}export DB_PASSWORD=\"QI5kvAlCs0gIswUFBWN5LrwHN\"${NC}"
echo -e "  ${BLUE}cd backend && ./mvnw spring-boot:run${NC}"
echo ""
echo -e "${YELLOW}JDBC URL:${NC}"
echo -e "  ${GREEN}jdbc:postgresql://${RDS_ENDPOINT}:${DB_PORT}/locum_production_db?currentSchema=locum_production${NC}"
echo ""
echo -e "${RED}⚠️  Security Note:${NC}"
echo -e "  Run ${BLUE}./revoke-local-rds-access.sh${NC} when you're done to remove public access"
echo ""

