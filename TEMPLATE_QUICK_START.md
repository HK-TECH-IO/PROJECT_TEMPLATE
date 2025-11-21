# Quick Start: Clone and Deploy in 2 Days

**For AI Agents**: This is your fast-track guide to deploying a customized version of this full-stack application.

**Time Estimate**: 12-18 hours over 2 days with AI agent assistance

---

## Prerequisites Checklist

Before starting, ensure you have:

- [ ] AWS account with programmatic access
- [ ] GitHub account
- [ ] Domain name (optional but recommended)
- [ ] AWS CLI configured with profile
- [ ] Docker Desktop installed and running
- [ ] Node.js 22+ installed
- [ ] Java 21 installed

---

## Day 1: Customization & AWS Setup (8-12 hours)

### Step 1: Clone and Customize (30 mins human + 20 mins AI)

**Human provides**:
- New project name
- Domain names (frontend and API)
- AWS account ID
- Database name and schema

**AI executes**:

```bash
# Clone the repository
git clone https://github.com/HK-TECH-IO/Locum-Production.git my-new-app
cd my-new-app

# Global search and replace
# OLD → NEW
# locum-production → my-new-app
# locum.hktech.io → myapp.example.com
# api.locum.hktech.io → api.myapp.example.com
# io.hktech.locumProduction → com.example.myapp
# locum_production_db → my_new_app_db
# locum_production → my_new_app (schema)
# 911167908209 → YOUR_AWS_ACCOUNT_ID
```

**Files requiring updates**:
1. `backend/pom.xml` - groupId, artifactId, name
2. `backend/src/main/java/**/*` - package names (refactor)
3. `backend/src/main/resources/application*.yml` - database URLs
4. `backend/Dockerfile` - any hardcoded names
5. `frontend/package.json` - name, description
6. `frontend/src/config.ts` - API_BASE_URL
7. `.github/workflows/*.yml` - S3 bucket, CloudFront ID (update after AWS setup)
8. `scripts/*.sh` - all deployment scripts

### Step 2: Customize Business Logic (1-2 hours human + 30 mins AI)

**Human provides**:
- Data model requirements
- API endpoints needed
- UI/UX preferences

**AI updates**:
1. Create/modify JPA entities in `backend/src/main/java/.../domain/`
2. Create Flyway migration in `backend/src/main/resources/db/migration/V*__*.sql`
3. Generate repositories, services, controllers
4. Update DTOs
5. Create React components in `frontend/src/components/`
6. Update routing in `frontend/src/App.tsx`

### Step 3: Test Locally (1 hour human)

```bash
# Start local PostgreSQL
docker run --name my-app-postgres \
  -e POSTGRES_DB=my_new_app_db \
  -e POSTGRES_USER=my_app_user \
  -e POSTGRES_PASSWORD=my_app_pass \
  -p 5433:5432 \
  -d postgres:16

# Run backend
cd backend
./mvnw spring-boot:run

# In another terminal, run frontend
cd frontend
npm install
npm run dev
```

**Verify**:
- [ ] Backend running at http://localhost:8080
- [ ] Frontend running at http://localhost:5173
- [ ] Can login and access features
- [ ] API calls working

### Step 4: Provision AWS Infrastructure (1 hour human + 1 hour AI + 30-60 mins waiting)

**Human provides AWS credentials**:

```bash
# Configure AWS CLI
aws configure --profile my-app-admin
# Enter: Access Key, Secret Key, Region (us-east-1), Output (json)
```

**AI executes** (adapt from existing scripts):

#### Create ECR Repository

```bash
aws ecr create-repository \
  --repository-name my-new-app-backend \
  --region us-east-1 \
  --profile my-app-admin
```

#### Create RDS PostgreSQL

```bash
aws rds create-db-instance \
  --db-instance-identifier my-new-app-db \
  --db-instance-class db.t4g.micro \
  --engine postgres \
  --engine-version 16 \
  --master-username my_app_user \
  --master-user-password 'GENERATE_STRONG_PASSWORD' \
  --allocated-storage 20 \
  --storage-type gp3 \
  --vpc-security-group-ids sg-XXXXXX \
  --db-subnet-group-name default \
  --backup-retention-period 7 \
  --no-publicly-accessible \
  --region us-east-1 \
  --profile my-app-admin
```

**Wait for RDS to be available** (15-30 mins) ⏳

#### Create Secrets Manager Secret

```bash
aws secretsmanager create-secret \
  --name my-new-app/prod/db \
  --description "Database credentials for my-new-app" \
  --secret-string '{
    "username":"my_app_user",
    "password":"GENERATED_PASSWORD",
    "engine":"postgres",
    "host":"my-new-app-db.XXXXX.us-east-1.rds.amazonaws.com",
    "port":5432,
    "dbname":"my_new_app_db",
    "schema":"my_new_app"
  }' \
  --region us-east-1 \
  --profile my-app-admin
```

#### Create ECS Cluster, Task Definition, Service

Use the template files in `infrastructure/` directory and adapt:
- ECS cluster name
- Task definition family name
- Container name and image
- Environment variables
- Secrets ARN

#### Create S3 Bucket and CloudFront

```bash
# Create S3 bucket
aws s3 mb s3://my-new-app-frontend --region us-east-1

# Configure for static website hosting
aws s3 website s3://my-new-app-frontend \
  --index-document index.html \
  --error-document index.html

# Create CloudFront distribution (use AWS Console or CLI with JSON config)
```

#### Configure VPC Peering (Critical!)

**Follow the detailed guide in** `VPC_PEERING_SUCCESS.md`

Key steps:
1. Identify ALB/ECS VPC and RDS VPC
2. Create peering connection
3. Accept peering connection
4. Update route tables in BOTH VPCs
5. Update security groups

### Step 5: Configure DNS (30 mins human + 15 mins AI + 5-60 mins propagation)

**In Route 53** (or your DNS provider):

```bash
# Create A record for frontend (CloudFront alias)
myapp.example.com → CloudFront distribution

# Create A record for API (ALB alias)
api.myapp.example.com → Application Load Balancer
```

**Request SSL certificates in ACM**:
- `*.example.com` or individual certificates for each subdomain

**Wait for DNS propagation** (5-60 mins) ⏳

---

## Day 2: Deployment & Testing (4-6 hours)

### Step 6: Initial Backend Deployment (1 hour AI + human monitoring)

```bash
# Build and push Docker image
cd backend
./mvnw clean package -DskipTests

docker build --platform linux/amd64 -t my-new-app-backend .

# Tag and push to ECR
aws ecr get-login-password --region us-east-1 --profile my-app-admin | \
  docker login --username AWS --password-stdin YOUR_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com

docker tag my-new-app-backend:latest \
  YOUR_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/my-new-app-backend:latest

docker push YOUR_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/my-new-app-backend:latest

# Force ECS to deploy new image
aws ecs update-service \
  --cluster my-app-cluster \
  --service my-app-backend-service \
  --force-new-deployment \
  --region us-east-1 \
  --profile my-app-admin
```

**Monitor deployment**:

```bash
# Watch ECS service events
aws ecs describe-services \
  --cluster my-app-cluster \
  --services my-app-backend-service \
  --region us-east-1 \
  --profile my-app-admin

# Check CloudWatch logs
aws logs tail /ecs/my-app-backend --follow --region us-east-1
```

**Verify backend health**:

```bash
curl https://api.myapp.example.com/actuator/health
# Should return: {"status":"UP"}
```

### Step 7: Frontend Deployment (30 mins AI)

```bash
cd frontend

# Build with production API URL
VITE_API_URL=https://api.myapp.example.com \
VITE_BUILD_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ") \
npm run build

# Sync to S3 with optimal cache headers
aws s3 sync dist/ s3://my-new-app-frontend/ \
  --delete \
  --cache-control "max-age=31536000,immutable" \
  --exclude "index.html" \
  --profile my-app-admin

aws s3 cp dist/index.html s3://my-new-app-frontend/index.html \
  --cache-control "no-cache,no-store,must-revalidate" \
  --profile my-app-admin

# Invalidate CloudFront cache
aws cloudfront create-invalidation \
  --distribution-id YOUR_CLOUDFRONT_ID \
  --paths "/*" \
  --region us-east-1 \
  --profile my-app-admin
```

**Wait for CloudFront invalidation** (2-5 mins) ⏳

**Verify frontend**:

```bash
curl -I https://myapp.example.com
# Should return: 200 OK
```

### Step 8: End-to-End Testing (1-2 hours human)

**Test checklist**:
- [ ] Frontend loads at https://myapp.example.com
- [ ] Can access login page
- [ ] Authentication works
- [ ] Can access protected routes
- [ ] API calls return data
- [ ] Forms can create/update data
- [ ] No CORS errors in browser console
- [ ] No 504 Gateway Timeouts
- [ ] Health check passes

**Common issues to check**:
- Security group rules (ALB → ECS → RDS)
- CORS configuration includes correct origins
- VPC peering routes are correct
- DNS points to correct resources
- CloudFront cache is invalidated

### Step 9: Setup CI/CD (1 hour AI + 30 mins human)

**In GitHub, add secrets**:

Settings → Secrets and variables → Actions → New repository secret

Required secrets:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `VITE_API_URL` (https://api.myapp.example.com)

**Update workflow files**:

`.github/workflows/backend-deploy.yml`:
- Update cluster name, service name, task definition
- Update ECR repository name
- Update AWS region

`.github/workflows/frontend-deploy-improved.yml`:
- Update S3 bucket name
- Update CloudFront distribution ID
- Update AWS region

**Test workflows**:

```bash
# Make a small change
echo "// Test CI/CD" >> backend/src/main/java/com/.../Application.java

git add .
git commit -m "test: trigger CI/CD"
git push origin main
```

**Monitor in GitHub**:
- Go to Actions tab
- Watch workflow execution
- Verify deployment succeeds

### Step 10: Final Verification (30 mins human)

**Production checklist**:
- [ ] Application accessible via custom domain
- [ ] SSL/TLS certificates active (https)
- [ ] Backend health check passing
- [ ] Database has test data
- [ ] CI/CD pipeline works
- [ ] CloudWatch logs flowing
- [ ] Auto-scaling configured
- [ ] Backups enabled
- [ ] Monitoring alerts set up
- [ ] Documentation updated

**Post-deployment tasks**:
- [ ] Remove unnecessary security group rules
- [ ] Review IAM permissions (least privilege)
- [ ] Set up cost alerts
- [ ] Configure log retention
- [ ] Document any customizations

---

## Quick Reference

### Essential Commands

**Check backend health**:
```bash
curl https://api.myapp.example.com/actuator/health
```

**Force ECS redeployment**:
```bash
aws ecs update-service --cluster CLUSTER --service SERVICE --force-new-deployment
```

**Invalidate CloudFront**:
```bash
aws cloudfront create-invalidation --distribution-id ID --paths "/*"
```

**View ECS logs**:
```bash
aws logs tail /ecs/my-app-backend --follow --since 10m
```

**Connect to RDS**:
```bash
./setup-local-rds-access.sh
```

### Important Files

| File | Purpose |
|------|---------|
| `PROJECT_TEMPLATE_GUIDE.md` | Comprehensive guide with all details |
| `VPC_PEERING_SUCCESS.md` | VPC peering setup (critical for connectivity) |
| `CICD_SETUP_GUIDE.md` | Complete CI/CD configuration |
| `CORS_AND_NETWORK_FIX_NEEDED.md` | CORS troubleshooting |
| `DEPLOYMENT_COMPLETE.md` | Production deployment summary |

### Troubleshooting

**504 Gateway Timeout**:
- Check ECS task is running
- Verify security group allows ALB → ECS
- Check health check configuration
- Increase health check grace period

**CORS Error**:
- Verify backend SecurityConfig includes frontend domain
- Check CloudFront is caching properly
- Clear browser cache

**Database Connection Timeout**:
- Verify VPC peering is active
- Check security group allows ECS → RDS
- Verify route tables have peering routes
- Check RDS security group inbound rules

**Frontend Not Updating**:
- Clear CloudFront cache
- Check S3 files were uploaded
- Verify build included latest changes
- Clear browser cache (Cmd+Shift+R)

---

## Success Criteria

✅ **You're done when**:
1. Frontend loads at your custom domain
2. Backend API responds at api.yourdomain.com
3. Can login and use all features
4. No errors in browser console
5. CI/CD deploys automatically on push
6. Health checks pass
7. Application is production-ready

---

## Next Steps

After successful deployment:
1. **Monitor** - Set up CloudWatch alerts
2. **Optimize** - Review costs and performance
3. **Scale** - Adjust ECS task count, RDS instance size
4. **Secure** - Regular security audits
5. **Maintain** - Keep dependencies updated

---

**Estimated Time Savings**: 60-70% compared to building from scratch

**Questions?** Refer to `PROJECT_TEMPLATE_GUIDE.md` for detailed explanations of every step.

Good luck! 🚀
