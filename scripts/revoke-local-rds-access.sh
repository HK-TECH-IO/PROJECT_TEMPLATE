#!/bin/bash

# Revoke Local RDS Access Script
# This script disables public access and removes your IP from security group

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
echo -e "${BLUE}  Revoke AWS RDS Local Access${NC}"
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

# Step 2: Remove IP from security group
echo -e "${YELLOW}Step 2: Removing your IP from security group...${NC}"
aws ec2 revoke-security-group-ingress \
    --group-id $RDS_SECURITY_GROUP \
    --protocol tcp \
    --port $DB_PORT \
    --cidr ${MY_IP}/32 \
    --region $AWS_REGION \
    --profile $AWS_PROFILE \
    2>&1

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ IP address removed from security group${NC}"
else
    echo -e "${YELLOW}⚠️  Rule may not exist or already removed${NC}"
fi
echo ""

# Step 3: Disable public accessibility
echo -e "${YELLOW}Step 3: Disabling public accessibility...${NC}"
aws rds modify-db-instance \
    --db-instance-identifier $RDS_INSTANCE \
    --no-publicly-accessible \
    --apply-immediately \
    --region $AWS_REGION \
    --profile $AWS_PROFILE \
    > /dev/null

echo -e "${GREEN}✅ Public accessibility disabled (will take 3-5 minutes to apply)${NC}"
echo ""

# Step 4: Wait for modification
echo -e "${YELLOW}Step 4: Waiting for modification to complete...${NC}"
aws rds wait db-instance-available \
    --db-instance-identifier $RDS_INSTANCE \
    --region $AWS_REGION \
    --profile $AWS_PROFILE

echo -e "${GREEN}✅ RDS instance is now secured${NC}"
echo ""

# Summary
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Access Revoked! 🔒${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${GREEN}Security improvements:${NC}"
echo -e "  ✅ Public accessibility disabled"
echo -e "  ✅ Your IP removed from security group"
echo -e "  ✅ RDS only accessible from VPC"
echo ""
echo -e "${YELLOW}To re-enable access later, run:${NC}"
echo -e "  ${BLUE}./setup-local-rds-access.sh${NC}"
echo ""

