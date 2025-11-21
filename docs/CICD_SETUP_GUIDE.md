# CI/CD Setup Guide for Locum Production

## 🎯 Overview

This guide will help you set up the automated CI/CD pipeline for the Locum Production application using GitHub Actions.

## 📦 What's Included

### 5 GitHub Actions Workflows

1. **`backend-deploy.yml`** - Automated backend deployment to ECS
2. **`frontend-deploy-improved.yml`** - Automated frontend deployment to S3/CloudFront
3. **`full-stack-deploy.yml`** - Smart full-stack deployment
4. **`pr-checks.yml`** - Pull request validation
5. **`frontend-deploy.yml`** - Original frontend deploy (for reference)

## 🚀 Quick Setup (5 minutes)

### Step 1: Create AWS IAM User for GitHub Actions

```bash
# 1. Create IAM user
aws iam create-user --user-name github-actions-locum-production

# 2. Create access key
aws iam create-access-key --user-name github-actions-locum-production

# Save the AccessKeyId and SecretAccessKey - you'll need them!
```

### Step 2: Attach IAM Policy

Create a file `github-actions-policy.json`:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ECRAccess",
      "Effect": "Allow",
      "Action": [
        "ecr:GetAuthorizationToken",
        "ecr:BatchCheckLayerAvailability",
        "ecr:GetDownloadUrlForLayer",
        "ecr:BatchGetImage",
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload"
      ],
      "Resource": "*"
    },
    {
      "Sid": "ECSAccess",
      "Effect": "Allow",
      "Action": [
        "ecs:DescribeTaskDefinition",
        "ecs:RegisterTaskDefinition",
        "ecs:UpdateService",
        "ecs:DescribeServices",
        "ecs:ListTasks",
        "ecs:DescribeTasks"
      ],
      "Resource": "*"
    },
    {
      "Sid": "S3Access",
      "Effect": "Allow",
      "Action": [
        "s3:PutObject",
        "s3:GetObject",
        "s3:DeleteObject",
        "s3:ListBucket"
      ],
      "Resource": [
        "arn:aws:s3:::locum-production-frontend",
        "arn:aws:s3:::locum-production-frontend/*"
      ]
    },
    {
      "Sid": "CloudFrontAccess",
      "Effect": "Allow",
      "Action": [
        "cloudfront:CreateInvalidation",
        "cloudfront:GetInvalidation"
      ],
      "Resource": "arn:aws:cloudfront::911167908209:distribution/E2EFH4M48I1L21"
    },
    {
      "Sid": "IAMPassRole",
      "Effect": "Allow",
      "Action": "iam:PassRole",
      "Resource": "arn:aws:iam::911167908209:role/*",
      "Condition": {
        "StringEquals": {
          "iam:PassedToService": "ecs-tasks.amazonaws.com"
        }
      }
    }
  ]
}
```

Attach the policy:

```bash
aws iam put-user-policy \
  --user-name github-actions-locum-production \
  --policy-name GithubActionsDeploymentPolicy \
  --policy-document file://github-actions-policy.json
```

### Step 3: Add Secrets to GitHub

1. Go to your repository: https://github.com/HK-TECH-IO/Locum-Production
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Add the following secrets:

| Secret Name | Value | Description |
|-------------|-------|-------------|
| `AWS_ACCESS_KEY_ID` | `AKIA...` | IAM user access key from Step 1 |
| `AWS_SECRET_ACCESS_KEY` | `******` | IAM user secret key from Step 1 |
| `VITE_API_URL` | `https://api.locum.hktech.io` | Backend API URL for frontend build |

### Step 4: Push the Workflows

The workflows are already in your repository. Just push them:

```bash
git add .github/workflows/
git commit -m "Add CI/CD workflows"
git push origin main
```

## ✅ Verify Setup

### Test Backend Deployment

1. Make a small change to backend code:
```bash
# Edit a comment in backend/src/main/java/...
git add backend/
git commit -m "test: trigger backend deployment"
git push origin main
```

2. Go to **Actions** tab in GitHub
3. You should see "Deploy Backend to ECS" running
4. Wait for it to complete (5-7 minutes)
5. Verify: https://api.locum.hktech.io/actuator/health

### Test Frontend Deployment

1. Make a small change to frontend code:
```bash
# Edit a comment in frontend/src/App.tsx
git add frontend/
git commit -m "test: trigger frontend deployment"
git push origin main
```

2. Go to **Actions** tab in GitHub
3. You should see "Deploy Frontend to S3 and CloudFront" running
4. Wait for it to complete (3-5 minutes)
5. Verify: https://locum.hktech.io

## 🎯 How It Works

### Automatic Deployments

When you push to `main`:

1. **GitHub Actions detects changes**
   - Changed files in `backend/` → triggers backend deployment
   - Changed files in `frontend/` → triggers frontend deployment
   - Changed both → triggers both deployments in parallel

2. **Backend Deployment Flow**
   ```
   Code Push → Build with Maven → Run Tests → Build Docker Image
   → Push to ECR → Update ECS Task → Deploy to Fargate
   → Health Check → ✅ Success
   ```

3. **Frontend Deployment Flow**
   ```
   Code Push → Install Dependencies → Build with Vite
   → Sync to S3 → Invalidate CloudFront → ✅ Success
   ```

### Manual Deployments

You can also trigger deployments manually:

1. Go to **Actions** tab
2. Select workflow (e.g., "Full Stack Deployment")
3. Click **Run workflow**
4. Choose options and click **Run workflow**

## 📊 Monitoring Deployments

### View Logs

1. Go to **Actions** tab
2. Click on the running/completed workflow
3. Click on the job (e.g., "Deploy Backend")
4. View detailed logs for each step

### Check Deployment Status

**Backend**:
```bash
# Check ECS service
aws ecs describe-services \
  --cluster visa-migration-dev-cluster \
  --services locum-production-backend-service

# Check health
curl https://api.locum.hktech.io/actuator/health
```

**Frontend**:
```bash
# Check S3 sync
aws s3 ls s3://locum-production-frontend/

# Check site
curl -I https://locum.hktech.io
```

## 🔄 Rollback Procedures

### Rollback Backend

```bash
# List previous task definitions
aws ecs list-task-definitions \
  --family-prefix locum-production-backend \
  --region us-east-1

# Rollback to previous version
aws ecs update-service \
  --cluster visa-migration-dev-cluster \
  --service locum-production-backend-service \
  --task-definition locum-production-backend:REVISION_NUMBER \
  --region us-east-1
```

### Rollback Frontend

Trigger a re-deployment from a previous commit:

```bash
# Find the commit you want to rollback to
git log --oneline

# Create a new branch from that commit
git checkout -b rollback-frontend COMMIT_SHA

# Push to main (or create PR)
git push origin rollback-frontend
```

Or manually restore from S3 versions (if versioning is enabled).

## 🐛 Troubleshooting

### "AWS credentials not found"

**Solution**: Double-check secrets in GitHub:
1. Settings → Secrets and variables → Actions
2. Verify `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` are set
3. Re-create secrets if needed

### "Permission denied" errors

**Solution**: Verify IAM policy is attached:
```bash
aws iam list-user-policies --user-name github-actions-locum-production
```

### Backend deployment fails at "Push to ECR"

**Solution**: Check ECR repository exists:
```bash
aws ecr describe-repositories --repository-names locum-production-backend
```

### Frontend deployment fails at "Invalidate CloudFront"

**Solution**: Verify CloudFront distribution ID:
```bash
aws cloudfront list-distributions --query 'DistributionList.Items[?Comment==`locum.hktech.io`]'
```

### "Task failed to start" (ECS)

**Solution**: Check CloudWatch logs:
```bash
aws logs tail /ecs/locum-production-backend --follow
```

## 📈 Advanced Features

### Add Slack Notifications

1. Create Slack webhook: https://api.slack.com/messaging/webhooks
2. Add secret `SLACK_WEBHOOK_URL` to GitHub
3. Add to workflow:
```yaml
- name: Notify Slack
  if: always()
  uses: 8398a7/action-slack@v3
  with:
    status: ${{ job.status }}
    webhook_url: ${{ secrets.SLACK_WEBHOOK_URL }}
```

### Add Environment Variables

For different environments (dev, staging, prod):

1. GitHub: Settings → Environments → New environment
2. Add environment-specific secrets
3. Reference in workflow:
```yaml
environment: production
```

### Enable Auto-rollback

Add health checks in workflow:
```yaml
- name: Health check and rollback
  run: |
    for i in {1..10}; do
      if curl -f https://api.locum.hktech.io/actuator/health; then
        echo "✅ Health check passed"
        exit 0
      fi
      sleep 30
    done
    echo "❌ Health check failed - rolling back"
    # Rollback logic here
    exit 1
```

## 📚 Resources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [AWS ECS Deploy Action](https://github.com/aws-actions/amazon-ecs-deploy-task-definition)
- [AWS CLI Reference](https://docs.aws.amazon.com/cli/latest/reference/)
- Project Documentation: See `DEPLOYMENT_COMPLETE.md`

## ✨ Best Practices

### 1. Use Feature Branches
```bash
git checkout -b feature/my-feature
# Make changes
git push origin feature/my-feature
# Create PR - automated checks run
```

### 2. Tag Releases
```bash
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

### 3. Review PR Checks
- All PRs run automated validation
- Fix any failures before merging
- Review deployment logs

### 4. Monitor Production
- Set up CloudWatch alarms
- Monitor deployment success rate
- Track error rates

## 🎉 Success Checklist

- [ ] AWS IAM user created
- [ ] IAM policy attached
- [ ] GitHub secrets configured
- [ ] Workflows pushed to repository
- [ ] Test backend deployment successful
- [ ] Test frontend deployment successful
- [ ] Health checks passing
- [ ] Rollback procedure tested
- [ ] Team trained on CI/CD process

## 📞 Support

If you need help:
1. Check workflow logs in GitHub Actions
2. Review AWS CloudWatch logs
3. Consult `.github/workflows/README.md`
4. Check `DEPLOYMENT_COMPLETE.md`

---

**Created**: November 21, 2025
**Status**: ✅ Ready to use
**Estimated Setup Time**: 5-10 minutes

🚀 **Happy Deploying!**

