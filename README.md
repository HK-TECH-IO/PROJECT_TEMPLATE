# 🚀 Full-Stack AWS Project Template

**Based on**: [Locum Production](https://github.com/HK-TECH-IO/Locum-Production) - Production-tested architecture  
**Purpose**: Accelerate development of React + Spring Boot + AWS applications  
**Time Savings**: 60-70% faster than building from scratch

---

## 📖 What Is This?

This repository serves as both a **working production application** and a **comprehensive template** for building similar full-stack applications. It includes:

- ✅ **Complete working application** deployed at [locum.hktech.io](https://locum.hktech.io)
- ✅ **Battle-tested AWS infrastructure** with VPC peering, ECS, RDS, CloudFront
- ✅ **Automated CI/CD pipeline** with GitHub Actions
- ✅ **Comprehensive documentation** (4000+ lines) for AI-assisted development
- ✅ **Realistic time estimates** based on actual development experience

---

## ⏱️ Development Timeline

### Building from Scratch (AI-Assisted)
**Total: 28-38 hours over 5 days**

| Day | Phase | Time | Human | AI | Waiting |
|-----|-------|------|-------|----|---------| 
| 1 | Setup & Backend | 6-8h | 2-3h | 1h | 3-4h |
| 2 | Frontend | 6-8h | 2-3h | 1h | 3-4h |
| 3-4 | AWS Infrastructure | 12-16h | 4-6h | 2h | 6-8h |
| 5 | CI/CD & Polish | 4-6h | 1-2h | 2h | 1-2h |

**Human time**: 9-14 hours (decisions, reviews, testing)  
**AI time**: 6-8 hours (coding, configuration, debugging)  
**Wait time**: 13-16 hours (AWS provisioning, DNS propagation)

### Using This Template (AI-Assisted)
**Total: 12-18 hours over 2 days**

| Day | Phase | Time | Human | AI | Waiting |
|-----|-------|------|-------|----|---------| 
| 1 | Customization & AWS | 8-12h | 3-4h | 3h | 2-5h |
| 2 | Deployment & Testing | 4-6h | 2-3h | 2h | 0-1h |

**Human time**: 5-7 hours  
**AI time**: 5-6 hours  
**Wait time**: 2-5 hours

**Time Saved: 60-70%** ⚡

---

## 🎯 Technology Stack

### Frontend
- **React** 19.1.1 with **Vite** 7.1.7
- **TypeScript** 5.9.3
- **Tailwind CSS** with Headless UI
- **TanStack Query** for data fetching
- **Axios** HTTP client

### Backend
- **Spring Boot** 3.2.0 with **Java** 21
- **PostgreSQL** 16
- **Spring Security** with JWT
- **Flyway** migrations
- **Reactive WebFlux** architecture

### Infrastructure (AWS)
- **ECS Fargate** - Container orchestration
- **RDS PostgreSQL** - Managed database
- **S3 + CloudFront** - Static hosting + CDN
- **Application Load Balancer** - Traffic distribution
- **VPC with Peering** - Secure network isolation
- **Route 53** - DNS management
- **Secrets Manager** - Credential storage

### CI/CD
- **GitHub Actions** - Automated deployments
- **Smart deployment** - Only deploys what changed
- **PR validation** - Tests and linting

---

## 📚 Documentation

### For AI Agents

1. **[PROJECT_TEMPLATE_GUIDE.md](PROJECT_TEMPLATE_GUIDE.md)** (2094 lines)
   - **Complete implementation guide** with code examples
   - **Realistic timelines** with human/AI/wait time breakdown
   - **Phase-by-phase walkthrough** from setup to production
   - **AWS infrastructure** setup with VPC peering
   - **Common pitfalls** and solutions
   - **Cost optimization** tips
   - **Security best practices**

2. **[TEMPLATE_QUICK_START.md](TEMPLATE_QUICK_START.md)** (500+ lines)
   - **2-day deployment guide** with step-by-step commands
   - **Day 1**: Customization & AWS setup
   - **Day 2**: Deployment & testing
   - **Troubleshooting** quick reference
   - **Success criteria** checklist

3. **[TEMPLATE_REPOSITORY_STRUCTURE.md](TEMPLATE_REPOSITORY_STRUCTURE.md)** (600+ lines)
   - **Blueprint** for creating template repository
   - **Placeholder strategy** for easy customization
   - **Search/replace mapping**
   - **Pre-configured features** list
   - **Maintenance guidelines**

### Supporting Documentation

- **[MEMORY_BANK.md](MEMORY_BANK.md)** - Project knowledge base
- **[DEPLOYMENT_COMPLETE.md](DEPLOYMENT_COMPLETE.md)** - Production deployment summary
- **[VPC_PEERING_SUCCESS.md](VPC_PEERING_SUCCESS.md)** - VPC peering setup
- **[CICD_SETUP_GUIDE.md](CICD_SETUP_GUIDE.md)** - CI/CD configuration
- **[LOCAL_RDS_ACCESS_GUIDE.md](LOCAL_RDS_ACCESS_GUIDE.md)** - Connect locally to AWS RDS

---

## 🚀 Quick Start

### Option 1: Clone This Repository

```bash
# Clone the repository
git clone https://github.com/HK-TECH-IO/Locum-Production.git my-new-app
cd my-new-app

# Follow the Quick Start guide
open TEMPLATE_QUICK_START.md
```

### Option 2: Use as Reference

Study the architecture and implementation, then build your own following the [PROJECT_TEMPLATE_GUIDE.md](PROJECT_TEMPLATE_GUIDE.md).

### Option 3: Future Template Repository

We recommend creating a dedicated template repository (see [TEMPLATE_REPOSITORY_STRUCTURE.md](TEMPLATE_REPOSITORY_STRUCTURE.md)) with:
- Sanitized code (no production secrets)
- Placeholder values for easy customization
- Automated customization scripts

---

## 🎓 Key Lessons Learned

This template captures hard-won lessons from production deployment:

### 1. **VPC Architecture**
- Two-VPC design (ALB/ECS + RDS) for security isolation
- VPC peering is **critical** for cross-VPC communication
- Route tables must be updated in **both** VPCs

### 2. **Network Troubleshooting**
- Security group rules: ALB → ECS → RDS (each must allow the next)
- Use **security group references** instead of CIDR ranges where possible
- ECS tasks need **public subnets** or NAT gateway for outbound traffic

### 3. **CORS Configuration**
- Backend must allow **all frontend origins** (including CloudFront)
- Check CORS before assuming network issues
- Test with `curl -H "Origin: https://yourdomain.com"` to isolate CORS

### 4. **Docker and ECS**
- Always build for `linux/amd64` (Fargate architecture)
- Multi-stage builds reduce image size significantly
- Health check grace period: 120+ seconds for Java Spring Boot

### 5. **CloudFront Caching**
- Static assets: `max-age=31536000,immutable`
- HTML files: `no-cache,no-store,must-revalidate`
- Always invalidate cache after deployment
- Embed build timestamp in JavaScript bundle

### 6. **CI/CD Pipeline**
- Smart deployment (only deploy what changed) saves time
- Workflow reusability with `workflow_call` trigger
- GitHub secrets for credentials, environment variables for config
- Monitor deployments with CloudWatch logs

### 7. **Database Management**
- Flyway for version-controlled migrations
- Separate schemas for better organization
- Connection pooling (HikariCP) with proper sizing
- Secrets Manager for credential rotation

### 8. **Time Management**
- **AWS wait times** (1-2 hours) are unavoidable - plan accordingly
- **Human decisions** (5-10 hours) are necessary - don't skip planning
- **Infrastructure debugging** (2-8 hours) is unpredictable on first deployment
- **AI agents accelerate coding** (10x) but not waiting or decision-making

---

## 💰 Cost Estimate

### Development Environment
| Service | Size | Monthly Cost |
|---------|------|--------------|
| ECS Fargate | 0.25 vCPU, 0.5 GB | ~$10 |
| RDS PostgreSQL | db.t4g.micro | ~$13 |
| S3 + CloudFront | Typical usage | ~$5 |
| ALB | Always-on | ~$16 |
| **Total** | | **~$44/month** |

### Production Environment
| Service | Size | Monthly Cost |
|---------|------|--------------|
| ECS Fargate | 0.5 vCPU, 1 GB | ~$20 |
| RDS PostgreSQL | db.t4g.small | ~$25 |
| S3 + CloudFront | Higher usage | ~$15 |
| ALB | Always-on | ~$16 |
| Route 53 | Hosted zone | ~$1 |
| **Total** | | **~$77/month** |

*Prices are estimates for us-east-1 region*

---

## 🔒 Security Highlights

- ✅ **VPC isolation** - Application and database in separate VPCs
- ✅ **No public RDS** - Database only accessible via VPC peering
- ✅ **Secrets Manager** - No hardcoded credentials
- ✅ **IAM least privilege** - Minimal permissions for each role
- ✅ **SSL/TLS everywhere** - ACM certificates for all domains
- ✅ **JWT authentication** - Stateless auth with expiration
- ✅ **Security groups** - Firewall rules at network level
- ✅ **Docker non-root user** - Container security best practice

---

## 📊 What AI Agents Accelerate

### 10x Faster with AI:
- ✅ Code generation (entities, controllers, components)
- ✅ Configuration files (YAML, JSON, Dockerfile)
- ✅ Troubleshooting iteration (no fatigue)
- ✅ Documentation generation
- ✅ Script execution and monitoring

### Same Timeline (AI doesn't help):
- ⏳ AWS resource provisioning (5-10 mins per resource)
- ⏳ DNS propagation (5 mins - 48 hours)
- 🤝 Human decision-making (architecture, UI/UX, business logic)
- 🤝 Human credential provision (security restrictions)
- 🔧 First-time infrastructure debugging (trial and error)

### Critical Path Bottlenecks:
1. **AWS waits** (1-2 hours) - unavoidable
2. **Human decisions** (5-10 hours) - necessary for quality
3. **Infrastructure debugging** (2-8 hours) - unpredictable on first deployment

---

## 🎯 Success Criteria

Your deployment is successful when:

- [x] Frontend loads at custom domain with HTTPS
- [x] Backend API responds with 200 OK
- [x] Database contains test data
- [x] Authentication flow works end-to-end
- [x] No CORS errors in browser console
- [x] No 504 Gateway Timeouts
- [x] CI/CD deploys automatically on push
- [x] Health checks pass consistently
- [x] CloudWatch logs are flowing

---

## 🤝 Contributing

This repository represents real production architecture. If you use it as a template:

1. **Share your experience** - What worked? What didn't?
2. **Report issues** - Help improve the documentation
3. **Submit improvements** - Better scripts, clearer docs, etc.

---

## 📄 License

MIT License - Use freely for commercial or personal projects

---

## 🙏 Acknowledgments

This template was built through:
- **Real production deployment** experience
- **AI-assisted development** (Claude, Cursor AI)
- **Iterative problem-solving** of complex AWS networking
- **Comprehensive documentation** of lessons learned

Special thanks to the AI coding assistants that made this rapid development possible while maintaining high code quality and thorough documentation.

---

## 📞 Support

**Documentation**: Start with [TEMPLATE_QUICK_START.md](TEMPLATE_QUICK_START.md)  
**Detailed Guide**: See [PROJECT_TEMPLATE_GUIDE.md](PROJECT_TEMPLATE_GUIDE.md)  
**Issues**: Check [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) first

---

**Time Investment to Use This Template**: 12-18 hours over 2 days  
**Time Saved vs Building from Scratch**: 16-20 hours (60-70%)  
**ROI**: Positive after first use 🎉

Happy building! 🚀

