# CORS and Network Configuration Fix Required

## Current Status - ✅ RESOLVED (November 21, 2025)

✅ **Frontend**: Deployed correctly at `https://locum.hktech.io`
✅ **Frontend shows**: Login page
✅ **Backend API**: Accessible at `https://api.locum.hktech.io`
✅ **CORS**: Working correctly
✅ **VPC Peering**: Implemented successfully
✅ **Login**: Working end-to-end

## The Problem

The infrastructure has a **network topology issue**:

1. **ALB** (Application Load Balancer): VPC `vpc-029afcefe02a604de` (10.0.0.0/16)
2. **RDS** (PostgreSQL Database): VPC `vpc-0088df9a6da9f1221` (172.31.0.0/16)
3. **ECS Tasks** (Backend): Need to be reachable by BOTH ALB and RDS

**Current Situation**:
- When ECS is in ALB VPC → ALB can reach it ✅, but RDS cannot ❌
- When ECS is in RDS VPC → RDS can reach it ✅, but ALB cannot ❌

## Solutions (Choose One)

### Option 1: VPC Peering (Recommended for Production)

Set up VPC peering between the two VPCs so they can communicate:

```bash
# 1. Create VPC peering connection
aws ec2 create-vpc-peering-connection \
  --vpc-id vpc-029afcefe02a604de \
  --peer-vpc-id vpc-0088df9a6da9f1221 \
  --region us-east-1

# 2. Accept the peering connection
# 3. Update route tables in both VPCs
# 4. Update security groups to allow traffic across the peering connection
```

### Option 2: Move RDS to ALB VPC (Simpler)

Migrate RDS to the same VPC as the ALB:

1. Create RDS snapshot
2. Restore to ALB VPC subnets
3. Update ECS environment variables with new RDS endpoint
4. Deploy

### Option 3: Use NAT Gateway / Transit Gateway

More complex, better for multiple VPCs.

### Option 4: Move Everything to One VPC (Simplest)

Start fresh with all resources in one VPC.

## Immediate Workaround

For now, to test the login functionality, you can:

1. **Temporarily allow public access to RDS** (NOT recommended for production)
2. Move ECS to ALB VPC
3. Test the login flow
4. Then implement proper VPC peering

## Backend Configuration

The backend **already has correct CORS** settings in `SecurityConfig.java`:

```java
String allowedOriginPatterns = System.getenv().getOrDefault("CORS_ALLOWED_ORIGINS",
    "http://localhost:*,https://dev.fintech.hktech.io,https://locum.hktech.io");
```

## What's Working

-  ✅ Frontend built with correct API URL: `https://api.locum.hktech.io`
- ✅ Frontend deployed to correct S3 bucket: `locum-production-frontend`
- ✅ CloudFront serving frontend correctly
- ✅ Backend Docker image built for AMD64
- ✅ Backend starts successfully and connects to RDS (when in RDS VPC)
- ✅ ALB health checks configured correctly (`/actuator/health`)
- ✅ Security group rules configured
- ✅ DNS configured: `api.locum.hktech.io` → ALB

## What Needs Fixing

- ❌ Network connectivity between ALB ↔ ECS ↔ RDS
- ❌ ECS tasks keep failing and restarting due to network issues

## Resolution Summary

**Date Resolved**: November 21, 2025

**Solution Implemented**: VPC Peering (Option 1)

**VPC Peering Connection**: `pcx-02d17557d047a8166`
- ALB/ECS VPC: `vpc-029afcefe02a604de` (10.0.0.0/16)
- RDS VPC: `vpc-0088df9a6da9f1221` (172.31.0.0/16)

**Verification**:
1. ✅ Set up VPC peering
2. ✅ Verified backend is accessible: `https://api.locum.hktech.io/actuator/health` → `{"status":"UP"}`
3. ✅ Login flow works end-to-end: Login API returns success
4. ✅ Documented in `VPC_PEERING_SUCCESS.md`

## Recommended Next Steps

1. ✅ ~~Immediate: Set up VPC peering (30-60 minutes)~~ **COMPLETED**
2. ✅ ~~Test: Verify backend is accessible~~ **COMPLETED**
3. ✅ ~~Test: Login flow works end-to-end~~ **COMPLETED**
4. ✅ ~~Document: Network architecture for future reference~~ **COMPLETED**
5. **Future**: Set up CloudWatch alarms for monitoring
6. **Future**: Configure auto-scaling policies

## Contact

If you need help with VPC peering or want to discuss the best approach, the configurations are all documented in this directory.

## Current Infrastructure Details

| Resource | ID/Name | VPC | Status |
|----------|---------|-----|--------|
| ALB | visa-migration-dev-alb | vpc-029afcefe02a604de | ✅ Running |
| ECS Cluster | visa-migration-dev-cluster | N/A | ✅ Running |
| ECS Service | locum-production-backend-service | vpc-029afcefe02a604de | ✅ HEALTHY |
| RDS Instance | locum-production-dev-db | vpc-0088df9a6da9f1221 | ✅ Running |
| VPC Peering | pcx-02d17557d047a8166 | Both VPCs | ✅ Active |
| Target Group | locum-production-backend-tg | N/A | ✅ 1 healthy target |
| CloudFront | E2EFH4M48I1L21 | N/A | ✅ Serving frontend |
| S3 Bucket | locum-production-frontend | N/A | ✅ Has latest code |

---

**Date**: November 21, 2025
**Status**: ✅ **RESOLVED** - VPC Peering implemented, all systems operational
**See**: `VPC_PEERING_SUCCESS.md` for complete implementation details

