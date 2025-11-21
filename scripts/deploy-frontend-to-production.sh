#!/bin/bash

# Deploy Frontend to Production
# This script deploys the frontend to locum.hktech.io

set -e

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Configuration
AWS_PROFILE="HKConsulting-AdminAccess-911167908209"
S3_BUCKET="locum-production-frontend"
CLOUDFRONT_DIST_ID="E2EFH4M48I1L21"
AWS_REGION="us-east-1"
API_URL="https://api.locum.hktech.io"

echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}   Deploy Frontend to locum.hktech.io${NC}"
echo -e "${GREEN}================================================${NC}"
echo ""

# Step 1: Check AWS credentials
echo -e "${YELLOW}Step 1: Checking AWS credentials...${NC}"
aws sts get-caller-identity --profile $AWS_PROFILE > /dev/null 2>&1
if [ $? -ne 0 ]; then
  echo -e "${RED}❌ AWS credentials expired or not found${NC}"
  echo -e "${YELLOW}Please run: aws sso login --profile $AWS_PROFILE${NC}"
  exit 1
fi
echo -e "${GREEN}✓ AWS credentials valid${NC}"
echo ""

# Step 2: Build frontend
echo -e "${YELLOW}Step 2: Building frontend with API URL: $API_URL${NC}"
cd "$(dirname "$0")/frontend"

BUILD_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
VITE_API_URL=$API_URL VITE_BUILD_TIME=$BUILD_TIME npm run build

if [ $? -ne 0 ]; then
  echo -e "${RED}❌ Frontend build failed${NC}"
  exit 1
fi
echo -e "${GREEN}✓ Frontend built successfully${NC}"
echo ""

# Step 3: Upload to S3
echo -e "${YELLOW}Step 3: Uploading to S3 bucket: $S3_BUCKET${NC}"
AWS_PROFILE=$AWS_PROFILE aws s3 sync dist/ s3://$S3_BUCKET/ \
  --delete \
  --region $AWS_REGION \
  --cache-control "public, max-age=31536000, immutable" \
  --exclude "*.html" \
  --exclude "*.json"

# Upload HTML and JSON with no-cache
AWS_PROFILE=$AWS_PROFILE aws s3 sync dist/ s3://$S3_BUCKET/ \
  --region $AWS_REGION \
  --exclude "*" \
  --include "*.html" \
  --include "*.json" \
  --cache-control "no-cache, no-store, must-revalidate"

if [ $? -ne 0 ]; then
  echo -e "${RED}❌ S3 upload failed${NC}"
  exit 1
fi
echo -e "${GREEN}✓ Files uploaded to S3${NC}"
echo ""

# Step 4: Invalidate CloudFront cache
echo -e "${YELLOW}Step 4: Invalidating CloudFront cache...${NC}"
INVALIDATION_ID=$(AWS_PROFILE=$AWS_PROFILE aws cloudfront create-invalidation \
  --distribution-id $CLOUDFRONT_DIST_ID \
  --paths "/*" \
  --region $AWS_REGION \
  --query 'Invalidation.Id' \
  --output text)

if [ $? -ne 0 ]; then
  echo -e "${RED}❌ CloudFront invalidation failed${NC}"
  exit 1
fi
echo -e "${GREEN}✓ CloudFront cache invalidation started (ID: $INVALIDATION_ID)${NC}"
echo ""

# Summary
echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}   Deployment Complete!${NC}"
echo -e "${GREEN}================================================${NC}"
echo ""
echo "✅ Frontend URL: https://locum.hktech.io"
echo "✅ API URL: $API_URL"
echo "✅ S3 Bucket: $S3_BUCKET"
echo "✅ CloudFront: $CLOUDFRONT_DIST_ID"
echo ""
echo -e "${YELLOW}Note: CloudFront invalidation takes 1-3 minutes to propagate${NC}"
echo "You can check status with:"
echo "  aws cloudfront get-invalidation --distribution-id $CLOUDFRONT_DIST_ID --id $INVALIDATION_ID --profile $AWS_PROFILE"
echo ""
echo -e "${GREEN}🎉 You can now access the updated frontend at https://locum.hktech.io${NC}"
echo ""

exit 0

