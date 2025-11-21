# Template Repository Structure

**Purpose**: Blueprint for creating `HK-TECH-IO/fullstack-aws-template` as a reusable GitHub template repository

**Based On**: Locum Production (production-tested architecture)

---

## Recommended Repository Structure

```
fullstack-aws-template/
├── README.md                           # Quick overview and getting started
├── PROJECT_TEMPLATE_GUIDE.md           # Comprehensive 2000+ line guide
├── TEMPLATE_QUICK_START.md             # 2-day deployment guide
├── LICENSE                             # MIT or preferred license
│
├── backend-template/                   # Spring Boot template
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   │   └── com/example/template/
│   │   │   │       ├── api/           # Sample REST controllers
│   │   │   │       │   ├── AuthController.java
│   │   │   │       │   ├── HealthController.java
│   │   │   │       │   └── SampleEntityController.java
│   │   │   │       ├── app/           # Service layer
│   │   │   │       │   ├── AuthService.java
│   │   │   │       │   └── SampleEntityService.java
│   │   │   │       ├── domain/        # JPA entities
│   │   │   │       │   ├── User.java
│   │   │   │       │   └── SampleEntity.java
│   │   │   │       ├── dto/           # Data Transfer Objects
│   │   │   │       │   ├── LoginRequest.java
│   │   │   │       │   ├── LoginResponse.java
│   │   │   │       │   └── SampleEntityDTO.java
│   │   │   │       ├── security/      # Security configuration
│   │   │   │       │   ├── SecurityConfig.java
│   │   │   │       │   ├── JwtTokenProvider.java
│   │   │   │       │   └── JwtAuthenticationFilter.java
│   │   │   │       ├── store/         # JPA repositories
│   │   │   │       │   ├── UserRepository.java
│   │   │   │       │   └── SampleEntityRepository.java
│   │   │   │       └── TemplateApplication.java
│   │   │   └── resources/
│   │   │       ├── application.yml             # Main config with placeholders
│   │   │       ├── application-local.yml       # Local dev config
│   │   │       ├── application-aws.yml         # AWS RDS config
│   │   │       └── db/
│   │   │           └── migration/
│   │   │               ├── V1__Create_users_table.sql
│   │   │               ├── V2__Create_sample_entity_table.sql
│   │   │               └── V3__Insert_initial_data.sql
│   │   └── test/
│   │       └── java/
│   │           └── com/example/template/
│   │               ├── api/
│   │               └── app/
│   ├── Dockerfile                      # Multi-stage AMD64 build
│   ├── pom.xml                         # Maven with all dependencies
│   ├── .mvn/
│   │   └── wrapper/
│   └── mvnw*                           # Maven wrapper scripts
│
├── frontend-template/                  # React + Vite template
│   ├── src/
│   │   ├── components/
│   │   │   ├── Layout.tsx              # App layout with header/footer
│   │   │   ├── ProtectedRoute.tsx      # Auth guard for routes
│   │   │   └── ui/                     # Reusable UI components
│   │   │       ├── Button.tsx
│   │   │       ├── Input.tsx
│   │   │       └── Card.tsx
│   │   ├── contexts/
│   │   │   └── AuthContext.tsx         # Authentication state management
│   │   ├── pages/
│   │   │   ├── Login.tsx               # Login page
│   │   │   ├── Dashboard.tsx           # Main dashboard
│   │   │   └── SampleEntity/           # Sample CRUD pages
│   │   │       ├── List.tsx
│   │   │       ├── Create.tsx
│   │   │       └── Edit.tsx
│   │   ├── services/
│   │   │   ├── api.ts                  # Axios instance with interceptors
│   │   │   ├── authService.ts          # Authentication API calls
│   │   │   └── sampleEntityService.ts  # Sample entity API calls
│   │   ├── types/
│   │   │   ├── auth.ts                 # Auth type definitions
│   │   │   └── sampleEntity.ts         # Entity type definitions
│   │   ├── config.ts                   # App configuration (API URL)
│   │   ├── App.tsx                     # Main app with routing
│   │   └── main.tsx                    # Entry point
│   ├── public/
│   │   └── favicon.ico
│   ├── index.html
│   ├── package.json                    # With all dependencies
│   ├── vite.config.ts                  # Vite configuration
│   ├── tailwind.config.js              # Tailwind with custom tokens
│   ├── postcss.config.js               # PostCSS config
│   ├── tsconfig.json                   # TypeScript config
│   └── .eslintrc.cjs                   # ESLint rules
│
├── .github/
│   └── workflows/
│       ├── backend-deploy.yml          # Backend CI/CD with parameters
│       ├── frontend-deploy.yml         # Frontend CI/CD with parameters
│       ├── full-stack-deploy.yml       # Smart deployment orchestration
│       └── pr-checks.yml               # PR validation (tests + lint)
│
├── infrastructure/                     # AWS infrastructure templates
│   ├── README.md                       # Infrastructure overview
│   ├── aws-setup-checklist.md          # Step-by-step AWS setup
│   ├── vpc-architecture.md             # VPC design with diagrams
│   ├── security-groups.md              # Security group configurations
│   ├── ecs-task-definition.json        # ECS task template
│   ├── rds-config.md                   # RDS setup guide
│   ├── cloudfront-config.md            # CloudFront configuration
│   └── route53-setup.md                # DNS configuration
│
├── scripts/                            # Deployment and utility scripts
│   ├── setup-local-environment.sh      # Local dev setup
│   ├── setup-local-rds-access.sh       # Enable RDS public access
│   ├── revoke-local-rds-access.sh      # Disable RDS public access
│   ├── deploy-backend.sh               # Manual backend deployment
│   ├── deploy-frontend.sh              # Manual frontend deployment
│   ├── deploy-full-stack.sh            # Full deployment script
│   ├── check-deployment-status.sh      # Health check script
│   ├── setup-vpc-peering.sh            # VPC peering automation
│   └── teardown-infrastructure.sh      # Clean up AWS resources
│
├── docs/                               # Detailed documentation
│   ├── ARCHITECTURE.md                 # System architecture overview
│   ├── VPC_PEERING_SETUP.md            # VPC peering step-by-step
│   ├── CORS_CONFIGURATION.md           # CORS setup and troubleshooting
│   ├── DNS_SETUP.md                    # DNS and SSL configuration
│   ├── CICD_SETUP.md                   # CI/CD pipeline setup
│   ├── SECURITY_BEST_PRACTICES.md      # Security guidelines
│   ├── COST_OPTIMIZATION.md            # AWS cost management
│   ├── MONITORING_SETUP.md             # CloudWatch and alerting
│   ├── TROUBLESHOOTING.md              # Common issues and solutions
│   └── LOCAL_DEVELOPMENT.md            # Local dev environment guide
│
├── .env.example                        # Environment variables template
├── .gitignore                          # Standard ignores
└── CHANGELOG.md                        # Version history

```

---

## Key Template Files with Placeholders

### 1. Backend `application.yml`

Use clear placeholders that are easy to find and replace:

```yaml
spring:
  application:
    name: {{PROJECT_NAME}}

  datasource:
    url: jdbc:postgresql://localhost:5433/{{DATABASE_NAME}}?currentSchema={{SCHEMA_NAME}}
    username: ${DB_USERNAME:{{DB_USER}}}
    password: ${DB_PASSWORD:{{DB_PASSWORD}}}

jwt:
  secret: ${JWT_SECRET:{{GENERATE_256_BIT_SECRET}}}
  expiration-ms: ${JWT_EXPIRATION_MS:86400000}

server:
  port: 8080
```

### 2. Backend `SecurityConfig.java`

```java
private static final String[] CORS_ALLOWED_ORIGINS = {
    "http://localhost:5173",
    "http://localhost:3000",
    "https://{{FRONTEND_DOMAIN}}",
    "https://www.{{FRONTEND_DOMAIN}}"
};
```

### 3. Frontend `config.ts`

```typescript
const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';
// Production: https://api.{{DOMAIN}}

export const config = {
  apiUrl: API_BASE_URL,
  appName: '{{APP_NAME}}',
  version: '1.0.0'
};
```

### 4. GitHub Actions Workflow

```yaml
env:
  AWS_REGION: {{AWS_REGION}}
  ECR_REPOSITORY: {{ECR_REPO_NAME}}
  ECS_CLUSTER: {{ECS_CLUSTER_NAME}}
  ECS_SERVICE: {{ECS_SERVICE_NAME}}
  ECS_TASK_DEFINITION: {{TASK_DEFINITION_NAME}}
  S3_BUCKET: {{S3_BUCKET_NAME}}
  CLOUDFRONT_DISTRIBUTION_ID: {{CLOUDFRONT_ID}}
```

### 5. `.env.example`

```bash
# Application
PROJECT_NAME={{PROJECT_NAME}}
ENVIRONMENT=development

# Database (Local)
DB_HOST=localhost
DB_PORT=5433
DB_NAME={{DATABASE_NAME}}
DB_USERNAME={{DB_USER}}
DB_PASSWORD={{DB_PASSWORD}}
DB_SCHEMA={{SCHEMA_NAME}}

# Database (AWS RDS)
RDS_ENDPOINT={{RDS_ENDPOINT}}
RDS_PORT=5432

# JWT
JWT_SECRET={{GENERATE_256_BIT_SECRET}}
JWT_EXPIRATION_MS=86400000

# AWS
AWS_ACCOUNT_ID={{AWS_ACCOUNT_ID}}
AWS_REGION={{AWS_REGION}}
AWS_PROFILE={{AWS_PROFILE}}

# Frontend
VITE_API_URL=https://api.{{DOMAIN}}
VITE_APP_NAME={{APP_NAME}}

# Infrastructure
ECR_REPOSITORY={{ECR_REPO_NAME}}
ECS_CLUSTER={{ECS_CLUSTER_NAME}}
ECS_SERVICE={{ECS_SERVICE_NAME}}
S3_BUCKET={{S3_BUCKET_NAME}}
CLOUDFRONT_DISTRIBUTION_ID={{CLOUDFRONT_ID}}

# Domains
FRONTEND_DOMAIN={{FRONTEND_DOMAIN}}
API_DOMAIN=api.{{DOMAIN}}
```

---

## Search and Replace Strategy

When using this template, AI agents should perform global search/replace for these placeholders:

| Placeholder | Example Value | Where Used |
|------------|---------------|------------|
| `{{PROJECT_NAME}}` | `my-awesome-app` | All config files, pom.xml, package.json |
| `{{DOMAIN}}` | `example.com` | Frontend, backend CORS, DNS config |
| `{{FRONTEND_DOMAIN}}` | `app.example.com` | CORS, CloudFront, Route 53 |
| `{{API_DOMAIN}}` | `api.example.com` | Frontend config, ALB, Route 53 |
| `{{DATABASE_NAME}}` | `my_app_db` | Backend config, RDS setup |
| `{{SCHEMA_NAME}}` | `my_app` | Backend config, Flyway |
| `{{DB_USER}}` | `my_app_user` | Backend config, RDS |
| `{{DB_PASSWORD}}` | Generate strong password | Backend config, Secrets Manager |
| `{{AWS_ACCOUNT_ID}}` | `123456789012` | ECR, IAM, workflows |
| `{{AWS_REGION}}` | `us-east-1` | All AWS configs |
| `{{AWS_PROFILE}}` | `my-app-admin` | Scripts |
| `{{APP_NAME}}` | `My Awesome App` | Frontend UI, metadata |
| `com.example.template` | `com.mycompany.myapp` | Java package names |
| `{{ECR_REPO_NAME}}` | `my-app-backend` | Workflows, scripts |
| `{{ECS_CLUSTER_NAME}}` | `my-app-cluster` | ECS config, workflows |
| `{{ECS_SERVICE_NAME}}` | `my-app-backend-service` | ECS config, workflows |
| `{{S3_BUCKET_NAME}}` | `my-app-frontend` | Frontend deploy, workflows |
| `{{CLOUDFRONT_ID}}` | `E1234567890ABC` | Frontend deploy, workflows |

---

## Pre-configured Template Features

### Backend Template Includes

✅ **Authentication**:
- JWT token generation and validation
- Login/logout endpoints
- Password hashing with BCrypt
- User entity and repository

✅ **Security**:
- CORS configuration for multiple origins
- Spring Security with JWT filter
- Health check endpoint (public)
- Actuator endpoints (secured)

✅ **Database**:
- Flyway migration setup
- Sample entity with CRUD operations
- PostgreSQL optimized configuration
- Connection pooling (HikariCP)

✅ **API Structure**:
- RESTful controllers with proper HTTP methods
- DTO pattern for request/response
- Service layer with business logic
- Repository layer with JPA

✅ **Docker**:
- Multi-stage build for optimization
- AMD64 platform specification
- Non-root user for security
- Health check configuration

### Frontend Template Includes

✅ **Authentication**:
- Auth context with React Context API
- Protected route component
- Login page with form validation
- Token storage and refresh logic

✅ **Routing**:
- React Router v6 setup
- Protected and public routes
- 404 page
- Navigation component

✅ **UI Components**:
- Layout with header, nav, footer
- Reusable form components
- Loading states
- Error boundaries

✅ **API Integration**:
- Axios instance with interceptors
- Request/response error handling
- JWT token injection
- TypeScript types for API responses

✅ **Styling**:
- Tailwind CSS configured
- Custom design tokens
- Responsive design utilities
- Dark mode ready

### Infrastructure Template Includes

✅ **VPC Configuration**:
- Two-VPC architecture (ALB/ECS + RDS)
- VPC peering setup guide
- Security group templates
- Route table configurations

✅ **ECS Setup**:
- Task definition with environment variables
- Service with auto-scaling
- ALB target group configuration
- Health check parameters

✅ **RDS Configuration**:
- PostgreSQL 16 setup
- Backup and maintenance windows
- Security group rules
- Secrets Manager integration

✅ **S3 + CloudFront**:
- Static website hosting
- Cache policy configuration
- SSL/TLS certificate setup
- Custom error pages

### CI/CD Template Includes

✅ **Automated Deployments**:
- Backend: Build → Test → Docker → ECR → ECS
- Frontend: Build → S3 Sync → CloudFront Invalidation
- Smart full-stack deployment (deploys only what changed)

✅ **PR Validation**:
- Backend tests
- Frontend linting
- Build verification
- Bundle size check

✅ **Workflow Features**:
- Manual workflow dispatch
- Workflow call for reusability
- Deployment status reporting
- Rollback capability

---

## Template Repository Setup Instructions

### Creating the Template Repository

1. **Create new repository**:
   ```bash
   gh repo create HK-TECH-IO/fullstack-aws-template --public --template
   ```

2. **Copy template files** from Locum Production:
   ```bash
   # Guides
   cp PROJECT_TEMPLATE_GUIDE.md fullstack-aws-template/
   cp TEMPLATE_QUICK_START.md fullstack-aws-template/
   
   # Backend (sanitized)
   cp -r backend fullstack-aws-template/backend-template
   # Remove sensitive data, use placeholders
   
   # Frontend (sanitized)
   cp -r frontend fullstack-aws-template/frontend-template
   # Remove sensitive data, use placeholders
   
   # Workflows (parameterized)
   cp -r .github fullstack-aws-template/
   # Update with placeholders
   
   # Scripts (generalized)
   cp scripts/*.sh fullstack-aws-template/scripts/
   # Update with placeholders
   
   # Documentation
   cp docs/*.md fullstack-aws-template/docs/
   ```

3. **Create placeholder replacement script**:
   ```bash
   # scripts/customize-template.sh
   # Automates search/replace of all placeholders
   ```

4. **Add template-specific files**:
   - `.env.example` with all placeholders
   - `CUSTOMIZATION_GUIDE.md`
   - `PLACEHOLDER_REFERENCE.md`

5. **Mark as template** in GitHub:
   - Repository Settings → Template repository ✓

### Using the Template Repository

When creating a new project:

1. **Click "Use this template"** on GitHub
2. **Run customization script**:
   ```bash
   ./scripts/customize-template.sh
   ```
3. **Follow TEMPLATE_QUICK_START.md** for 2-day deployment

---

## Maintenance and Updates

### Keeping Template Current

**Monthly**:
- Update dependencies in `pom.xml` and `package.json`
- Test with latest AWS services
- Update documentation with new best practices

**Quarterly**:
- Major version updates (Spring Boot, React, Node.js)
- Review AWS pricing and optimize configurations
- Update example code with new patterns

**Version Tagging**:
- Use semantic versioning (v1.0.0, v1.1.0, etc.)
- Tag stable releases
- Maintain CHANGELOG.md

---

## Benefits of Template Repository

**Time Savings**:
- 60-70% faster project setup
- Proven architecture reduces trial and error
- Pre-configured CI/CD eliminates setup time

**Quality Assurance**:
- Battle-tested in production
- Security best practices baked in
- Performance optimizations included

**Consistency**:
- Standardized project structure
- Common conventions across projects
- Easy onboarding for new developers

**Knowledge Transfer**:
- Comprehensive documentation
- Lessons learned captured
- AI-agent friendly format

---

**Next Steps**: Create the template repository and test with a new project to validate the customization process.

**Estimated Setup Time**: 4-6 hours to create and test template repository

**Estimated Time Savings Per Project**: 16-20 hours

**ROI**: After 1-2 projects, template pays for itself

