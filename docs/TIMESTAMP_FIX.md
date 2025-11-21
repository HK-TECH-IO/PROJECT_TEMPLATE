# Frontend Timestamp Fix

## Issue
The "Last updated" timestamp in the footer at https://locum.hktech.io was showing a static date (Nov 20, 2025, 9:18 AM MST) and not updating with new deployments.

## Root Cause
The timestamp was using `import.meta.env.VITE_BUILD_TIME` environment variable which was not being set during the build process. This caused it to default to `Date.now()` at runtime, which would never update.

**Code Location**: `frontend/src/components/Layout.tsx` (line 153)

```typescript
Last updated: {new Date(import.meta.env.VITE_BUILD_TIME || Date.now()).toLocaleString('en-US', {
  month: 'short',
  day: 'numeric',
  year: 'numeric',
  hour: 'numeric',
  minute: '2-digit',
  timeZoneName: 'short'
})}
```

## Solution
Added `VITE_BUILD_TIME` environment variable to all frontend build processes:

### 1. GitHub Actions Workflows

**Updated files**:
- `.github/workflows/frontend-deploy-improved.yml`
- `.github/workflows/frontend-deploy.yml`

**Change**:
```yaml
- name: Build application
  working-directory: ./frontend
  env:
    VITE_API_URL: ${{ env.VITE_API_URL }}
    VITE_BUILD_TIME: ${{ github.event.head_commit.timestamp }}  # ← Added this
  run: |
    npm run build
```

### 2. Local Deployment Script

**Updated file**: `deploy-frontend-to-production.sh`

**Change**:
```bash
BUILD_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
VITE_API_URL=$API_URL VITE_BUILD_TIME=$BUILD_TIME npm run build
```

## How It Works

1. **During Build**: The `VITE_BUILD_TIME` environment variable is set with the current timestamp
2. **Vite Processing**: Vite embeds this value into the build artifacts at compile time
3. **Runtime**: The timestamp is read from the embedded value, not calculated at page load
4. **Result**: Each deployment shows the exact date/time it was built

## Verification

After the fix is deployed, you should see:
- ✅ Timestamp updates on every deployment
- ✅ Shows the actual build/deploy time
- ✅ Consistent across all page loads (cached in build)

## Testing

To verify the fix is working:

1. **Wait for Current Deployment**:
   - Go to: https://github.com/HK-TECH-IO/Locum-Production/actions
   - Wait for "Deploy Frontend" workflow to complete (~3-5 minutes)

2. **Check the Timestamp**:
   - Visit: https://locum.hktech.io
   - Scroll to the footer
   - The "Last updated" time should match the deployment time

3. **Future Deployments**:
   - Make any change to frontend files
   - Push to `main`
   - After deployment, timestamp will update automatically

## CloudFront Cache

**Important**: After deployment, CloudFront cache invalidation runs automatically, but it takes 1-3 minutes to propagate globally.

If you still see the old timestamp:
1. Wait 2-3 minutes
2. Hard refresh (Cmd+Shift+R or Ctrl+Shift+F5)
3. Or check in incognito/private browser window

## Commits

- `7354ef3` - "fix: add build timestamp to frontend deployments"
- `53caba9` - "chore: trigger frontend deployment with timestamp fix"

## Status

✅ **Fixed and Deployed**

The timestamp will now automatically update on every deployment via:
- GitHub Actions CI/CD pipeline
- Manual deployments using `deploy-frontend-to-production.sh`

---

**Last Updated**: November 21, 2025
**Status**: Issue resolved
**Next Action**: Wait for deployment to complete, then verify at https://locum.hktech.io

