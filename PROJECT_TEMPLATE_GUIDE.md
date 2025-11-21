# Full-Stack AWS Project Template Guide

**Template Based On:** Locum Production Application
**Last Updated:** November 21, 2025
**Purpose:** Comprehensive guide for AI agents to build React + Spring Boot + AWS applications

---

## 🎯 Executive Summary

This template enables rapid development of production-ready full-stack applications with automated CI/CD pipelines, based on proven architecture from the Locum Production project.

### Technology Stack

**Frontend:**

- React 19.1.1 with Vite 7.1.7
- TypeScript 5.9.3
- Tailwind CSS with Headless UI
- TanStack Query for data fetching
- Axios HTTP client

**Backend:**

- Spring Boot 3.2.0 with Java 21
- PostgreSQL 16 database
- Spring Security with JWT authentication
- Flyway for database migrations
- Reactive WebFlux architecture

**Infrastructure:**

- AWS ECS Fargate (container orchestration)
- AWS RDS PostgreSQL (managed database)
- AWS S3 + CloudFront (static hosting + CDN)
- AWS Application Load Balancer
- AWS VPC with peering for cross-VPC communication
- Route 53 for DNS

**CI/CD:**

- GitHub Actions workflows
- Automated deployments on push to main
- Pull request validation
- Docker multi-stage builds

### Key Architecture Decisions

1. **Two VPC Design**: Separate VPCs for ALB/ECS and RDS with VPC peering for security isolation
2. **AMD64 Architecture**: All Docker images built for `linux/amd64` to match Fargate
3. **Secrets Management**: AWS Secrets Manager for database credentials
4. **Caching Strategy**: CloudFront with proper cache headers for optimal performance
5. **Health Checks**: Spring Boot Actuator with ALB health check integration

---

## ⏱️ Realistic AI-Agent Development Timeline

### Building from Scratch with AI Agent

**Total Time: 28-38 hours over 5 days**

#### Day 1: Setup & Backend (6-8 hours, 2-3 hours human time)

- AI agent generates project structure, entities, repositories, services, controllers (15 mins)
- AI agent sets up Dockerfile, application.yml, security configuration (15 mins)
- AI agent creates Flyway migrations and test data seeds (10 mins)
- **Human reviews**: Architecture decisions, business logic requirements (1-2 hours)
- AI agent implements feedback and runs local tests (30 mins)
- **Human tests**: Local backend connectivity, API endpoints (1 hour)
- **Deliverables**: Working Spring Boot API with PostgreSQL, authentication

#### Day 2: Frontend (6-8 hours, 2-3 hours human time)

- AI agent scaffolds React + Vite + TypeScript project (10 mins)
- AI agent creates routing, auth context, protected routes (15 mins)
- AI agent builds components: Layout, Login, Dashboard, forms (30 mins)
- AI agent integrates Tailwind CSS with custom design system (15 mins)
- **Human reviews**: UI/UX, design tokens, user flows (1-2 hours)
- AI agent implements design changes (30 mins)
- **Human tests**: User authentication, navigation, form submissions (1 hour)
- **Deliverables**: Complete frontend with authentication and core features

#### Day 3-4: AWS Infrastructure (12-16 hours, 4-6 hours human time)

- AI agent creates ECR repository, pushes Docker image (30 mins)
- AI agent provisions RDS PostgreSQL instance (10 mins)
- **AWS wait time**: RDS provisioning (15-30 mins) ⏳
- AI agent creates ECS cluster, task definition, service (20 mins)
- AI agent configures Application Load Balancer, target groups (15 mins)
- AI agent sets up S3 bucket and CloudFront distribution (15 mins)
- AI agent configures VPCs, security groups, initial routing (20 mins)
- **First deployment attempt**: Likely hits network connectivity issues (30 mins)
- **Human + AI troubleshooting**: VPC peering, security groups, routing (3-4 hours)
  - Diagnosing cross-VPC connectivity
  - Configuring security group rules
  - Setting up VPC peering connection
  - Updating route tables
  - Testing and iterating
- AI agent configures Route 53 DNS records (10 mins)
- **DNS propagation wait**: 5-60 mins ⏳
- **Human verification**: Test all endpoints, health checks (1 hour)
- **Deliverables**: Fully deployed application on AWS with working API and frontend

#### Day 5: CI/CD & Polish (4-6 hours, 1-2 hours human time)

- **Human provides**: GitHub tokens, AWS credentials for IAM user (30 mins)
- AI agent creates GitHub Actions workflows (backend, frontend, full-stack, PR checks) (30 mins)
- AI agent configures secrets, IAM policies for CI/CD (15 mins)
- AI agent tests deployment workflows (1-2 hours)
- AI agent creates comprehensive documentation (1 hour)
- **Human reviews**: Documentation, deployment process, rollback procedures (30 mins-1 hour)
- **Deliverables**: Automated CI/CD pipeline, complete documentation

### Using This Template with AI Agent

**Total Time: 12-18 hours over 2 days**
**Time Saved: 60-70%**

#### Day 1: Customization & AWS Setup (8-12 hours, 3-4 hours human time)

- AI agent clones template repository (1 min)
- AI agent performs global search/replace for project names, domains, AWS account IDs (5 mins)
- AI agent updates package names, imports, configuration files (15 mins)
- **Human provides**: Business logic requirements, data models, API specs (1-2 hours)
- AI agent customizes entities, DTOs, services, components based on requirements (30 mins)
- AI agent provisions AWS resources using template scripts (30 mins)
- **AWS wait time**: Resource provisioning (30-60 mins) ⏳
- AI agent configures security groups, DNS using known working configuration (30 mins)
- **Human provides**: AWS credentials, GitHub secrets, domain configuration (1-2 hours)
- **Deliverables**: Customized application with AWS infrastructure ready

#### Day 2: Deployment & Testing (4-6 hours, 2-3 hours human time)

- AI agent runs initial deployments (backend and frontend) (30 mins)
- AI agent monitors deployment logs and health checks (30 mins)
- **Minor troubleshooting**: Usually minimal with proven template (1-2 hours)
- **Human performs**: End-to-end testing, user acceptance (1-2 hours)
- AI agent fixes any issues found in testing (30 mins)
- AI agent redeploys with fixes (30 mins)
- **Human final verification**: Sign-off on production readiness (30 mins)
- **Deliverables**: Production-ready application with working CI/CD

---

## 📋 Prerequisites

### Required Tools

- **Node.js**: 22.12+ (for Vite 7 compatibility)
- **Java**: 21 (use SDKMAN for version management)
- **Docker**: Latest stable version
- **PostgreSQL**: 16 (can use Docker)
- **AWS CLI**: Latest version with SSO configured
- **Git**: Latest version

### Required Accounts

- GitHub organization or personal account
- AWS account with programmatic access
- Domain name (optional but recommended for production)

### Required Knowledge (Human)

- Basic understanding of React and Spring Boot
- AWS fundamentals (VPC, EC2, RDS, S3)
- Git workflow
- REST API concepts

---

## 🏗️ Phase 1: Local Development Environment Setup

### Node.js Setup

```bash
# Install NVM (Node Version Manager)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Install Node.js 22
nvm install 22
nvm use 22
nvm alias default 22

# Verify installation
node --version  # Should be 22.x.x
npm --version   # Should be 10.x.x
```

### Java Setup

```bash
# Install SDKMAN
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

# Install Java 21
sdk install java 21.0.1-open
sdk use java 21.0.1-open

# Verify installation
java --version  # Should be 21.x.x
```

### PostgreSQL with Docker

```bash
# Create Docker network
docker network create locum-network

# Run PostgreSQL container
docker run --name locum-postgres \
  --network locum-network \
  -e POSTGRES_DB=locum_production_db \
  -e POSTGRES_USER=locum_production_user \
  -e POSTGRES_PASSWORD=locum_production_pass \
  -p 5433:5432 \
  -d postgres:16

# Verify connection
docker exec -it locum-postgres psql -U locum_production_user -d locum_production_db
```

### VS Code Extensions (Recommended)

- ESLint
- Prettier
- Tailwind CSS IntelliSense
- Java Extension Pack
- Spring Boot Extension Pack
- Docker
- GitLens

---

## 🔧 Phase 2: Backend Development (Spring Boot)

### Project Structure

```
backend/
├── src/main/java/com/example/app/
│   ├── api/                    # REST controllers
│   │   ├── AuthController.java
│   │   ├── UserController.java
│   │   └── [EntityController].java
│   ├── app/                    # Service layer
│   │   ├── [Entity]Service.java
│   │   └── AuthService.java
│   ├── domain/                 # JPA entities
│   │   ├── [Entity].java
│   │   └── User.java
│   ├── dto/                    # Data Transfer Objects
│   │   ├── [Entity]DTO.java
│   │   └── LoginRequest.java
│   ├── security/               # Security configuration
│   │   ├── SecurityConfig.java
│   │   ├── JwtTokenProvider.java
│   │   └── JwtAuthenticationFilter.java
│   ├── store/                  # JPA repositories
│   │   ├── [Entity]Repository.java
│   │   └── UserRepository.java
│   └── Application.java        # Main Spring Boot class
├── src/main/resources/
│   ├── application.yml         # Main configuration
│   ├── application-local.yml   # Local dev config
│   ├── application-aws.yml     # AWS RDS config
│   └── db/migration/           # Flyway migrations
│       ├── V1__Create_tables.sql
│       └── V2__Insert_seed_data.sql
├── Dockerfile
└── pom.xml
```

### Key Configuration Files

#### `application.yml` (Main Config)

```yaml
spring:
  application:
    name: my-application

  datasource:
    url: jdbc:postgresql://localhost:5433/my_database?currentSchema=my_schema
    username: ${DB_USERNAME:my_user}
    password: ${DB_PASSWORD:my_password}
    driver-class-name: org.postgresql.Driver
    hikari:
      maximum-pool-size: 20
      minimum-idle: 5
      connection-timeout: 30000

  jpa:
    hibernate:
      ddl-auto: validate
    show-sql: false
    properties:
      hibernate:
        format_sql: true
        dialect: org.hibernate.dialect.PostgreSQLDialect
        default_schema: my_schema

  flyway:
    enabled: true
    locations: classpath:db/migration
    schemas: my_schema
    baseline-on-migrate: true

jwt:
  secret: ${JWT_SECRET:change-this-to-a-secure-random-secret-minimum-256-bits}
  expiration-ms: ${JWT_EXPIRATION_MS:86400000}

server:
  port: 8080

management:
  endpoints:
    web:
      exposure:
        include: health,info,metrics

logging:
  level:
    root: INFO
```

#### `SecurityConfig.java` (CORS + JWT)

```java
@Configuration
@EnableWebSecurity
public class SecurityConfig {

    private static final String[] CORS_ALLOWED_ORIGINS = {
        "http://localhost:5173",      // Local dev
        "https://app.example.com",    // Production frontend
        "https://dev.example.com"     // Dev frontend
    };

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .cors(cors -> cors.configurationSource(corsConfigurationSource()))
            .csrf(csrf -> csrf.disable())
            .sessionManagement(session ->
                session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizedHttpRequests(auth -> auth
                .requestMatchers("/api/auth/**", "/actuator/health").permitAll()
                .requestMatchers("/api/admin/**").hasRole("ADMIN")
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtAuthenticationFilter(),
                UsernamePasswordAuthenticationFilter.class);

        return http.build();
    }

    @Bean
    public CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration configuration = new CorsConfiguration();
        configuration.setAllowedOrigins(Arrays.asList(CORS_ALLOWED_ORIGINS));
        configuration.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS"));
        configuration.setAllowedHeaders(Arrays.asList("*"));
        configuration.setAllowCredentials(true);
        configuration.setMaxAge(3600L);

        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", configuration);
        return source;
    }
}
```

#### `Dockerfile` (Multi-stage AMD64 Build)

```dockerfile
# Stage 1: Build
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Runtime
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

**CRITICAL**: Always build for AMD64:

```bash
docker build --platform linux/amd64 -t my-backend .
```

### Database Migrations (Flyway)

#### `V1__Create_tables.sql`

```sql
CREATE SCHEMA IF NOT EXISTS my_schema;

SET search_path TO my_schema;

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) NOT NULL DEFAULT 'USER',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Add your domain tables here
CREATE TABLE my_entities (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_by BIGINT REFERENCES users(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_my_entities_created_by ON my_entities(created_by);
```

### Local Testing

```bash
# Terminal 1: Start PostgreSQL (if not running)
docker start locum-postgres

# Terminal 2: Run backend
cd backend
./mvnw spring-boot:run

# Terminal 3: Test endpoints
curl http://localhost:8080/actuator/health
# Response: {"status":"UP"}
```

---

## ⚛️ Phase 3: Frontend Development (React + Vite)

### Project Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── Layout.tsx          # Main layout with navigation
│   │   ├── ProtectedRoute.tsx  # Route guard for authenticated pages
│   │   └── [Feature]Component.tsx
│   ├── contexts/
│   │   └── AuthContext.tsx     # Authentication state management
│   ├── pages/
│   │   ├── Login.tsx           # Login page
│   │   ├── Dashboard.tsx       # Main dashboard
│   │   └── [Feature]Page.tsx
│   ├── services/
│   │   ├── api.ts              # Axios HTTP client
│   │   └── authService.ts      # Authentication API calls
│   ├── config.ts               # Environment configuration
│   ├── App.tsx                 # Main routing
│   └── main.tsx                # Entry point
├── public/
├── index.html
├── package.json
├── vite.config.ts
├── tailwind.config.js
└── tsconfig.json
```

### Key Configuration Files

#### `vite.config.ts`

```typescript
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react-swc";

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    proxy: {
      "/api": {
        target: "http://localhost:8080",
        changeOrigin: true,
      },
    },
  },
  build: {
    outDir: "dist",
    sourcemap: false,
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ["react", "react-dom", "react-router-dom"],
        },
      },
    },
  },
});
```

#### `config.ts` (Environment Configuration)

```typescript
export const API_BASE_URL = import.meta.env.VITE_API_URL || "http://localhost:8080";

export const config = {
  apiUrl: API_BASE_URL,
  environment: import.meta.env.MODE,
  buildTime: import.meta.env.VITE_BUILD_TIME || new Date().toISOString(),
};
```

#### `tailwind.config.js`

```javascript
/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
  theme: {
    extend: {
      colors: {
        brand: {
          50: "#f0f9ff",
          100: "#e0f2fe",
          500: "#0ea5e9",
          600: "#0284c7",
          700: "#0369a1",
        },
      },
      fontFamily: {
        sans: ["Inter", "system-ui", "sans-serif"],
        mono: ["IBM Plex Mono", "monospace"],
      },
    },
  },
  plugins: [],
};
```

#### `AuthContext.tsx` (Authentication State)

```typescript
import React, { createContext, useState, useEffect, useContext } from "react";
import { authService } from "../services/authService";

interface AuthContextType {
  isAuthenticated: boolean;
  isLoading: boolean;
  isAdmin: boolean;
  login: (email: string, password: string) => Promise<void>;
  logout: () => void;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [isAuthenticated, setIsAuthenticated] = useState(false);
  const [isLoading, setIsLoading] = useState(true);
  const [isAdmin, setIsAdmin] = useState(false);

  useEffect(() => {
    checkAuthStatus();
  }, []);

  const checkAuthStatus = async () => {
    try {
      const token = localStorage.getItem("authToken");
      if (token) {
        const response = await authService.validateToken(token);
        setIsAuthenticated(true);
        setIsAdmin(response.data.role === "ADMIN");
      }
    } catch (error) {
      localStorage.removeItem("authToken");
      setIsAuthenticated(false);
    } finally {
      setIsLoading(false);
    }
  };

  const login = async (email: string, password: string) => {
    const response = await authService.login(email, password);
    localStorage.setItem("authToken", response.data.token);
    setIsAuthenticated(true);
    setIsAdmin(response.data.role === "ADMIN");
  };

  const logout = () => {
    localStorage.removeItem("authToken");
    setIsAuthenticated(false);
    setIsAdmin(false);
  };

  return <AuthContext.Provider value={{ isAuthenticated, isLoading, isAdmin, login, logout }}>{children}</AuthContext.Provider>;
};

export const useAuth = () => {
  const context = useContext(AuthContext);
  if (!context) throw new Error("useAuth must be used within AuthProvider");
  return context;
};
```

### Local Testing

```bash
# Terminal 1: Backend (already running from Phase 2)
cd backend && ./mvnw spring-boot:run

# Terminal 2: Frontend
cd frontend
npm install
npm run dev

# Open browser: http://localhost:5173
```

---

## ☁️ Phase 4: AWS Infrastructure Setup

### Prerequisites

```bash
# Configure AWS CLI with SSO
aws configure sso
# Follow prompts to set up profile

# Export profile for use
export AWS_PROFILE=my-profile
```

### Resource Creation Order

**IMPORTANT**: Create in this exact order to avoid dependency issues:

1. ✅ VPCs and Subnets
2. ✅ Security Groups
3. ✅ RDS Database
4. ✅ ECR Repository
5. ✅ Application Load Balancer
6. ✅ ECS Cluster and Task Definition
7. ✅ ECS Service
8. ✅ VPC Peering (if RDS in different VPC)
9. ✅ S3 Bucket
10. ✅ CloudFront Distribution
11. ✅ Route 53 DNS Records

### 1. VPC Architecture

**Recommended**: Two VPC design for security isolation

**ALB/ECS VPC** (`10.0.0.0/16`):

- Contains: Application Load Balancer, ECS Fargate tasks
- Public subnets with Internet Gateway
- Private subnets with NAT Gateway (optional, for cost savings can use public only)

**RDS VPC** (`172.31.0.0/16`):

- Contains: RDS PostgreSQL instance
- Private subnets only
- No direct internet access

**VPC Peering**: Connects the two VPCs for ECS → RDS communication

### 2. RDS PostgreSQL Setup

```bash
# Create RDS instance
aws rds create-db-instance \
  --db-instance-identifier my-app-db \
  --db-instance-class db.t4g.micro \
  --engine postgres \
  --engine-version 16.1 \
  --master-username my_user \
  --master-user-password 'SecurePassword123!' \
  --allocated-storage 20 \
  --vpc-security-group-ids sg-xxxxx \
  --db-subnet-group-name my-db-subnet-group \
  --db-name my_database \
  --backup-retention-period 7 \
  --storage-encrypted \
  --no-publicly-accessible \
  --region us-east-1

# Wait for creation (5-10 minutes)
aws rds wait db-instance-available --db-instance-identifier my-app-db
```

**Cost**: ~$15-18/month for db.t4g.micro

### 3. ECR Repository

```bash
# Create ECR repository
aws ecr create-repository \
  --repository-name my-app-backend \
  --region us-east-1

# Get repository URI
ECR_URI=$(aws ecr describe-repositories \
  --repository-names my-app-backend \
  --query 'repositories[0].repositoryUri' \
  --output text)

# Login to ECR
aws ecr get-login-password --region us-east-1 | \
  docker login --username AWS --password-stdin $ECR_URI

# Build and push
cd backend
docker build --platform linux/amd64 -t my-app-backend .
docker tag my-app-backend:latest $ECR_URI:latest
docker push $ECR_URI:latest
```

### 4. Application Load Balancer

```bash
# Create ALB
aws elbv2 create-load-balancer \
  --name my-app-alb \
  --subnets subnet-xxxxx subnet-yyyyy \
  --security-groups sg-xxxxx \
  --scheme internet-facing \
  --type application \
  --region us-east-1

# Create target group
aws elbv2 create-target-group \
  --name my-app-backend-tg \
  --protocol HTTP \
  --port 8080 \
  --vpc-id vpc-xxxxx \
  --health-check-enabled \
  --health-check-path /actuator/health \
  --health-check-interval-seconds 30 \
  --health-check-timeout-seconds 5 \
  --healthy-threshold-count 2 \
  --unhealthy-threshold-count 3 \
  --target-type ip \
  --region us-east-1

# Create listener
aws elbv2 create-listener \
  --load-balancer-arn arn:aws:elasticloadbalancing:... \
  --protocol HTTPS \
  --port 443 \
  --certificates CertificateArn=arn:aws:acm:... \
  --default-actions Type=forward,TargetGroupArn=arn:aws:elasticloadbalancing:...
```

### 5. ECS Cluster and Service

#### Create Task Definition JSON

```json
{
  "family": "my-app-backend",
  "networkMode": "awsvpc",
  "requiresCompatibilities": ["FARGATE"],
  "cpu": "256",
  "memory": "512",
  "executionRoleArn": "arn:aws:iam::ACCOUNT_ID:role/ecsTaskExecutionRole",
  "containerDefinitions": [
    {
      "name": "backend",
      "image": "ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/my-app-backend:latest",
      "portMappings": [
        {
          "containerPort": 8080,
          "protocol": "tcp"
        }
      ],
      "environment": [
        {
          "name": "SPRING_DATASOURCE_URL",
          "value": "jdbc:postgresql://my-app-db.xxxxx.us-east-1.rds.amazonaws.com:5432/my_database?currentSchema=my_schema"
        }
      ],
      "secrets": [
        {
          "name": "DB_USERNAME",
          "valueFrom": "arn:aws:secretsmanager:us-east-1:ACCOUNT_ID:secret:my-app/db:username::"
        },
        {
          "name": "DB_PASSWORD",
          "valueFrom": "arn:aws:secretsmanager:us-east-1:ACCOUNT_ID:secret:my-app/db:password::"
        }
      ],
      "logConfiguration": {
        "logDriver": "awslogs",
        "options": {
          "awslogs-group": "/ecs/my-app-backend",
          "awslogs-region": "us-east-1",
          "awslogs-stream-prefix": "ecs"
        }
      }
    }
  ]
}
```

#### Create ECS Resources

```bash
# Create cluster
aws ecs create-cluster \
  --cluster-name my-app-cluster \
  --region us-east-1

# Register task definition
aws ecs register-task-definition \
  --cli-input-json file://task-definition.json

# Create service
aws ecs create-service \
  --cluster my-app-cluster \
  --service-name my-app-backend-service \
  --task-definition my-app-backend:1 \
  --desired-count 1 \
  --launch-type FARGATE \
  --network-configuration "awsvpcConfiguration={subnets=[subnet-xxxxx,subnet-yyyyy],securityGroups=[sg-xxxxx],assignPublicIp=ENABLED}" \
  --load-balancers "targetGroupArn=arn:aws:elasticloadbalancing:...,containerName=backend,containerPort=8080" \
  --health-check-grace-period-seconds 120 \
  --region us-east-1
```

### 6. S3 and CloudFront for Frontend

```bash
# Create S3 bucket
aws s3api create-bucket \
  --bucket my-app-frontend \
  --region us-east-1

# Configure bucket for static website hosting
aws s3 website s3://my-app-frontend/ \
  --index-document index.html \
  --error-document index.html

# Build and upload frontend
cd frontend
VITE_API_URL=https://api.example.com \
  VITE_BUILD_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ") \
  npm run build

aws s3 sync dist/ s3://my-app-frontend/ \
  --delete \
  --cache-control "public, max-age=31536000, immutable" \
  --exclude "index.html" \
  --exclude "*.html"

# Upload HTML files with no-cache
aws s3 sync dist/ s3://my-app-frontend/ \
  --exclude "*" \
  --include "*.html" \
  --cache-control "no-cache, no-store, must-revalidate"

# Create CloudFront distribution
aws cloudfront create-distribution \
  --origin-domain-name my-app-frontend.s3.amazonaws.com \
  --default-root-object index.html
  # ... (additional CloudFront config)
```

### 7. Route 53 DNS

```bash
# Create hosted zone (if not exists)
aws route53 create-hosted-zone \
  --name example.com \
  --caller-reference $(date +%s)

# Create A record for frontend
aws route53 change-resource-record-sets \
  --hosted-zone-id Z123456 \
  --change-batch '{
    "Changes": [{
      "Action": "CREATE",
      "ResourceRecordSet": {
        "Name": "app.example.com",
        "Type": "A",
        "AliasTarget": {
          "HostedZoneId": "Z2FDTNDATAQYW2",
          "DNSName": "d1234.cloudfront.net",
          "EvaluateTargetHealth": false
        }
      }
    }]
  }'

# Create A record for API
aws route53 change-resource-record-sets \
  --hosted-zone-id Z123456 \
  --change-batch '{
    "Changes": [{
      "Action": "CREATE",
      "ResourceRecordSet": {
        "Name": "api.example.com",
        "Type": "A",
        "AliasTarget": {
          "HostedZoneId": "Z35SXDOTRQ7X7K",
          "DNSName": "my-app-alb-123456.us-east-1.elb.amazonaws.com",
          "EvaluateTargetHealth": true
        }
      }
    }]
  }'
```

---

## 🌐 Phase 5: VPC Peering Setup (Critical for Cross-VPC Communication)

**Problem**: ECS tasks in ALB VPC need to access RDS in a different VPC

**Solution**: VPC Peering with proper routing

### Step 1: Create VPC Peering Connection

```bash
# Create peering connection
aws ec2 create-vpc-peering-connection \
  --vpc-id vpc-xxxxx \
  --peer-vpc-id vpc-yyyyy \
  --region us-east-1

# Accept peering connection
aws ec2 accept-vpc-peering-connection \
  --vpc-peering-connection-id pcx-xxxxx \
  --region us-east-1
```

### Step 2: Update Route Tables

```bash
# Get all route tables for ALB/ECS VPC
ALB_ROUTE_TABLES=$(aws ec2 describe-route-tables \
  --filters "Name=vpc-id,Values=vpc-xxxxx" \
  --query 'RouteTables[*].RouteTableId' \
  --output text)

# Add route to RDS VPC for each route table
for RTB in $ALB_ROUTE_TABLES; do
  aws ec2 create-route \
    --route-table-id $RTB \
    --destination-cidr-block 172.31.0.0/16 \
    --vpc-peering-connection-id pcx-xxxxx
done

# Add route to ALB/ECS VPC from RDS VPC
RDS_ROUTE_TABLE=$(aws ec2 describe-route-tables \
  --filters "Name=vpc-id,Values=vpc-yyyyy" \
  --query 'RouteTables[0].RouteTableId' \
  --output text)

aws ec2 create-route \
  --route-table-id $RDS_ROUTE_TABLE \
  --destination-cidr-block 10.0.0.0/16 \
  --vpc-peering-connection-id pcx-xxxxx
```

### Step 3: Update Security Groups

```bash
# Allow ECS security group to access RDS
aws ec2 authorize-security-group-ingress \
  --group-id sg-rds-xxxxx \
  --protocol tcp \
  --port 5432 \
  --source-group sg-ecs-xxxxx
```

### Verification

```bash
# Test from ECS task (exec into running container)
aws ecs execute-command \
  --cluster my-app-cluster \
  --task TASK_ID \
  --container backend \
  --interactive \
  --command "/bin/sh"

# Inside container
nc -zv my-app-db.xxxxx.us-east-1.rds.amazonaws.com 5432
# Should return: succeeded!
```

---

## 🔒 Phase 6: DNS and CORS Configuration

### DNS Setup Checklist

1. **Purchase Domain** (if needed): Route 53, Namecheap, GoDaddy
2. **Create Hosted Zone**: Route 53
3. **Request SSL Certificates**: AWS Certificate Manager
   - Frontend: `app.example.com` or `example.com`
   - Backend API: `api.example.com`
4. **Create A Records**: Point to CloudFront and ALB
5. **Wait for Propagation**: 5 mins - 48 hours (usually 15-30 mins)

### CORS Configuration

**Backend (`SecurityConfig.java`)**:

```java
private static final String[] CORS_ALLOWED_ORIGINS = {
    "http://localhost:5173",           // Local development
    "https://app.example.com",         // Production frontend
    "https://dev.example.com",         // Dev environment
    "https://staging.example.com"      // Staging environment
};
```

**Frontend (Build-time configuration)**:

```bash
# Local development
VITE_API_URL=http://localhost:8080 npm run dev

# Production build
VITE_API_URL=https://api.example.com npm run build
```

### Common CORS Issues

**Issue**: `Access-Control-Allow-Origin` error
**Solution**:

1. Verify frontend URL is in backend's `CORS_ALLOWED_ORIGINS`
2. Check protocol (http vs https)
3. Verify no trailing slashes
4. Redeploy backend after CORS changes

**Issue**: Preflight (OPTIONS) request fails
**Solution**:

1. Ensure `OPTIONS` method is allowed in CORS config
2. Verify ALB forwards OPTIONS requests to ECS
3. Check security group allows all required traffic

---

## 🚀 Phase 7: CI/CD Pipeline Setup

### GitHub Actions Workflow Structure

```
.github/workflows/
├── backend-deploy.yml          # Backend deployment to ECS
├── frontend-deploy.yml         # Frontend deployment to S3/CloudFront
├── full-stack-deploy.yml       # Smart orchestration
└── pr-checks.yml               # Pull request validation
```

### Required GitHub Secrets

Go to: **Settings → Secrets and variables → Actions**

| Secret Name             | Value                     | Description                         |
| ----------------------- | ------------------------- | ----------------------------------- |
| `AWS_ACCESS_KEY_ID`     | `AKIA...`                 | IAM user access key                 |
| `AWS_SECRET_ACCESS_KEY` | `***`                     | IAM user secret key                 |
| `VITE_API_URL`          | `https://api.example.com` | Backend API URL for frontend builds |

### IAM Policy for GitHub Actions

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ECRFullAccess",
      "Effect": "Allow",
      "Action": ["ecr:GetAuthorizationToken", "ecr:BatchCheckLayerAvailability", "ecr:GetDownloadUrlForLayer", "ecr:BatchGetImage", "ecr:PutImage", "ecr:InitiateLayerUpload", "ecr:UploadLayerPart", "ecr:CompleteLayerUpload"],
      "Resource": "*"
    },
    {
      "Sid": "ECSDeployment",
      "Effect": "Allow",
      "Action": ["ecs:DescribeTaskDefinition", "ecs:RegisterTaskDefinition", "ecs:UpdateService", "ecs:DescribeServices"],
      "Resource": "*"
    },
    {
      "Sid": "S3FrontendAccess",
      "Effect": "Allow",
      "Action": ["s3:PutObject", "s3:GetObject", "s3:DeleteObject", "s3:ListBucket"],
      "Resource": ["arn:aws:s3:::my-app-frontend", "arn:aws:s3:::my-app-frontend/*"]
    },
    {
      "Sid": "CloudFrontInvalidation",
      "Effect": "Allow",
      "Action": ["cloudfront:CreateInvalidation", "cloudfront:GetInvalidation"],
      "Resource": "arn:aws:cloudfront::ACCOUNT_ID:distribution/*"
    },
    {
      "Sid": "IAMPassRole",
      "Effect": "Allow",
      "Action": "iam:PassRole",
      "Resource": "arn:aws:iam::ACCOUNT_ID:role/*",
      "Condition": {
        "StringEquals": {
          "iam:PassedToService": "ecs-tasks.amazonaws.com"
        }
      }
    }
  ]
}
```

### Backend Deployment Workflow

**`.github/workflows/backend-deploy.yml`**:

```yaml
name: Deploy Backend to ECS

on:
  push:
    branches: [main]
    paths:
      - "backend/**"
      - ".github/workflows/backend-deploy.yml"
  workflow_dispatch:
  workflow_call:

env:
  AWS_REGION: us-east-1
  ECR_REPOSITORY: my-app-backend
  ECS_CLUSTER: my-app-cluster
  ECS_SERVICE: my-app-backend-service
  ECS_TASK_DEFINITION: my-app-backend

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Set up JDK 21
        uses: actions/setup-java@v4
        with:
          distribution: "temurin"
          java-version: "21"
          cache: "maven"

      - name: Build with Maven
        working-directory: ./backend
        run: ./mvnw clean package -DskipTests

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Login to Amazon ECR
        id: login-ecr
        uses: aws-actions/amazon-ecr-login@v2

      - name: Build and push Docker image
        env:
          ECR_REGISTRY: ${{ steps.login-ecr.outputs.registry }}
          IMAGE_TAG: ${{ github.sha }}
        run: |
          cd backend
          docker build --platform linux/amd64 -t $ECR_REGISTRY/$ECR_REPOSITORY:$IMAGE_TAG .
          docker tag $ECR_REGISTRY/$ECR_REPOSITORY:$IMAGE_TAG $ECR_REGISTRY/$ECR_REPOSITORY:latest
          docker push $ECR_REGISTRY/$ECR_REPOSITORY:$IMAGE_TAG
          docker push $ECR_REGISTRY/$ECR_REPOSITORY:latest

      - name: Update ECS service
        run: |
          aws ecs update-service \
            --cluster $ECS_CLUSTER \
            --service $ECS_SERVICE \
            --force-new-deployment \
            --region $AWS_REGION

      - name: Wait for deployment
        run: |
          aws ecs wait services-stable \
            --cluster $ECS_CLUSTER \
            --services $ECS_SERVICE \
            --region $AWS_REGION

      - name: Verify health
        run: |
          for i in {1..10}; do
            if curl -f https://api.example.com/actuator/health; then
              echo "✅ Backend is healthy"
              exit 0
            fi
            echo "Waiting for backend to be healthy..."
            sleep 30
          done
          echo "❌ Backend health check failed"
          exit 1
```

### Frontend Deployment Workflow

**`.github/workflows/frontend-deploy.yml`**:

```yaml
name: Deploy Frontend to S3 and CloudFront

on:
  push:
    branches: [main]
    paths:
      - "frontend/**"
      - ".github/workflows/frontend-deploy.yml"
  workflow_dispatch:
  workflow_call:

env:
  AWS_REGION: us-east-1
  S3_BUCKET: my-app-frontend
  CLOUDFRONT_DISTRIBUTION_ID: E1234567890ABC
  NODE_VERSION: "22"

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: "npm"
          cache-dependency-path: frontend/package-lock.json

      - name: Install dependencies
        working-directory: ./frontend
        run: npm ci

      - name: Build frontend
        working-directory: ./frontend
        env:
          VITE_API_URL: ${{ secrets.VITE_API_URL }}
          VITE_BUILD_TIME: ${{ github.event.repository.pushed_at }}
        run: npm run build

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Sync to S3 (immutable assets)
        working-directory: ./frontend/dist
        run: |
          aws s3 sync . s3://$S3_BUCKET/ \
            --delete \
            --cache-control "public, max-age=31536000, immutable" \
            --exclude "*.html"

      - name: Sync to S3 (HTML files)
        working-directory: ./frontend/dist
        run: |
          aws s3 sync . s3://$S3_BUCKET/ \
            --exclude "*" \
            --include "*.html" \
            --cache-control "no-cache, no-store, must-revalidate"

      - name: Invalidate CloudFront
        run: |
          aws cloudfront create-invalidation \
            --distribution-id $CLOUDFRONT_DISTRIBUTION_ID \
            --paths "/*"

      - name: Verify deployment
        run: |
          sleep 30
          if curl -f https://app.example.com; then
            echo "✅ Frontend is accessible"
          else
            echo "❌ Frontend verification failed"
            exit 1
          fi
```

### Full-Stack Orchestration Workflow

**`.github/workflows/full-stack-deploy.yml`**:

```yaml
name: Full Stack Deployment

on:
  push:
    branches: [main]
  workflow_dispatch:

jobs:
  detect-changes:
    runs-on: ubuntu-latest
    outputs:
      backend_changed: ${{ steps.filter.outputs.backend }}
      frontend_changed: ${{ steps.filter.outputs.frontend }}
    steps:
      - uses: actions/checkout@v4
      - uses: dorny/paths-filter@v2
        id: filter
        with:
          filters: |
            backend:
              - 'backend/**'
            frontend:
              - 'frontend/**'

  deploy-backend:
    needs: detect-changes
    if: needs.detect-changes.outputs.backend_changed == 'true'
    uses: ./.github/workflows/backend-deploy.yml
    secrets: inherit

  deploy-frontend:
    needs: detect-changes
    if: needs.detect-changes.outputs.frontend_changed == 'true'
    uses: ./.github/workflows/frontend-deploy.yml
    secrets: inherit

  summary:
    needs: [detect-changes, deploy-backend, deploy-frontend]
    if: always()
    runs-on: ubuntu-latest
    steps:
      - name: Deployment Summary
        run: |
          echo "## Deployment Summary" >> $GITHUB_STEP_SUMMARY
          echo "" >> $GITHUB_STEP_SUMMARY
          echo "- Backend: ${{ needs.detect-changes.outputs.backend_changed == 'true' && '✅ Deployed' || '⏭️ Skipped' }}" >> $GITHUB_STEP_SUMMARY
          echo "- Frontend: ${{ needs.detect-changes.outputs.frontend_changed == 'true' && '✅ Deployed' || '⏭️ Skipped' }}" >> $GITHUB_STEP_SUMMARY
```

---

## 📊 Phase 8: Monitoring and Observability

### CloudWatch Logs

```bash
# Create log group
aws logs create-log-group \
  --log-group-name /ecs/my-app-backend \
  --region us-east-1

# Tail logs
aws logs tail /ecs/my-app-backend --follow
```

### Health Checks

**ECS Task Health Check** (ALB):

- Path: `/actuator/health`
- Interval: 30 seconds
- Timeout: 5 seconds
- Healthy threshold: 2
- Unhealthy threshold: 3
- Grace period: 120 seconds

**Manual Health Verification**:

```bash
# Backend health
curl https://api.example.com/actuator/health

# Frontend accessibility
curl -I https://app.example.com

# ECS service status
aws ecs describe-services \
  --cluster my-app-cluster \
  --services my-app-backend-service \
  --query 'services[0].{Status:status,Running:runningCount,Desired:desiredCount,Health:healthCheckGracePeriodSeconds}'
```

### CloudWatch Alarms (Recommended)

```bash
# Create alarm for ECS CPU utilization
aws cloudwatch put-metric-alarm \
  --alarm-name my-app-backend-high-cpu \
  --alarm-description "Alert when ECS task CPU > 80%" \
  --metric-name CPUUtilization \
  --namespace AWS/ECS \
  --statistic Average \
  --period 300 \
  --evaluation-periods 2 \
  --threshold 80 \
  --comparison-operator GreaterThanThreshold \
  --dimensions Name=ServiceName,Value=my-app-backend-service Name=ClusterName,Value=my-app-cluster

# Create alarm for ALB unhealthy targets
aws cloudwatch put-metric-alarm \
  --alarm-name my-app-backend-unhealthy-targets \
  --alarm-description "Alert when targets are unhealthy" \
  --metric-name UnHealthyHostCount \
  --namespace AWS/ApplicationELB \
  --statistic Maximum \
  --period 60 \
  --evaluation-periods 2 \
  --threshold 1 \
  --comparison-operator GreaterThanOrEqualToThreshold
```

---

## ⚠️ Common Pitfalls and Solutions

### 1. Docker Architecture Mismatch

**Problem**: `exec /opt/java/openjdk/bin/java: exec format error`

**Root Cause**: Docker image built for ARM64 (Mac M1/M2), but ECS Fargate runs AMD64

**Solution**:

```bash
# ALWAYS build with platform flag
docker build --platform linux/amd64 -t my-backend .
```

**Prevention**: Add to Dockerfile comment and CI/CD workflow

### 2. VPC Connectivity Issues

**Problem**: `java.net.SocketTimeoutException: Connect timed out` (ECS to RDS)

**Root Cause**: ECS tasks can't reach RDS across different VPCs

**Solution**:

1. Implement VPC peering
2. Update route tables in both VPCs
3. Update RDS security group to allow ECS security group
4. Verify with `nc -zv` from ECS task

**Time to Fix**: 2-4 hours (includes learning and testing)

### 3. IAM Permission Errors

**Problem**: `AccessDeniedException: User is not authorized to perform: logs:CreateLogGroup`

**Root Cause**: ECS task execution role lacks CloudWatch Logs permissions

**Solution**:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents"],
      "Resource": "arn:aws:logs:*:*:*"
    }
  ]
}
```

### 4. Frontend Not Updating

**Problem**: Users still see old frontend after deployment

**Root Cause**: CloudFront cache not invalidated

**Solution**:

```bash
# Invalidate CloudFront cache
aws cloudfront create-invalidation \
  --distribution-id E1234567890ABC \
  --paths "/*"

# Wait 30-60 seconds for propagation
```

**Prevention**: Add invalidation step to CI/CD workflow

### 5. CORS Errors

**Problem**: `Access to XMLHttpRequest blocked by CORS policy`

**Root Cause**: Frontend origin not in backend's allowed origins list

**Solution**:

1. Add frontend URL to `SecurityConfig.java` CORS_ALLOWED_ORIGINS
2. Rebuild and redeploy backend
3. Verify with browser DevTools Network tab

**Common Mistakes**:

- Protocol mismatch (http vs https)
- Trailing slash in URL
- Subdomain not included

### 6. 504 Gateway Timeout

**Problem**: ALB returns 504 when accessing API

**Root Cause**: ALB can't reach ECS tasks

**Possible Causes**:

1. ECS security group doesn't allow ALB
2. Health check is failing
3. Application startup time > grace period
4. ECS tasks in wrong subnets

**Solution**:

```bash
# Check ECS security group allows ALB
aws ec2 describe-security-groups --group-ids sg-ecs-xxxxx

# Should have inbound rule from ALB security group on port 8080

# Increase health check grace period
aws ecs update-service \
  --cluster my-app-cluster \
  --service my-app-backend-service \
  --health-check-grace-period-seconds 120
```

### 7. Database Connection Exhaustion

**Problem**: `Unable to acquire JDBC Connection`

**Root Cause**: Too many open connections to RDS

**Solution**:

```yaml
# application.yml
spring:
  datasource:
    hikari:
      maximum-pool-size: 20
      minimum-idle: 5
      connection-timeout: 30000
      max-lifetime: 1800000
```

### 8. CloudFront Caching Too Aggressively

**Problem**: API responses are cached when they shouldn't be

**Root Cause**: CloudFront caching API endpoints

**Solution**: Only put CloudFront in front of frontend (S3), not backend API. Use ALB directly for API.

---

## 🔐 Security Best Practices

### 1. Secrets Management

**DO**:

- ✅ Store credentials in AWS Secrets Manager
- ✅ Reference secrets in ECS task definition
- ✅ Rotate secrets regularly
- ✅ Use IAM roles instead of access keys where possible

**DON'T**:

- ❌ Hard-code credentials in code
- ❌ Commit credentials to Git
- ❌ Use same credentials across environments

### 2. Network Security

**DO**:

- ✅ Keep RDS in private subnets
- ✅ Use security groups as "least privilege firewalls"
- ✅ Enable VPC Flow Logs
- ✅ Use VPC peering instead of public internet

**DON'T**:

- ❌ Enable public access on RDS
- ❌ Use 0.0.0.0/0 in security groups (except for ALB)
- ❌ Skip TLS/SSL encryption

### 3. Application Security

**DO**:

- ✅ Use HTTPS everywhere
- ✅ Implement JWT with expiration
- ✅ Validate all inputs
- ✅ Use prepared statements (prevent SQL injection)
- ✅ Implement rate limiting

**DON'T**:

- ❌ Return detailed error messages to clients
- ❌ Log sensitive information
- ❌ Trust client-side validation alone

### 4. IAM Best Practices

**DO**:

- ✅ Use separate IAM users for humans vs. automation
- ✅ Enable MFA for console access
- ✅ Follow least privilege principle
- ✅ Regularly audit IAM permissions

**DON'T**:

- ❌ Share IAM credentials
- ❌ Use root account for daily operations
- ❌ Give admin access unless absolutely necessary

---

## 💰 Cost Optimization

### Monthly Cost Estimate (Development Environment)

| Resource                  | Configuration         | Approximate Cost  |
| ------------------------- | --------------------- | ----------------- |
| RDS PostgreSQL            | db.t4g.micro          | $15-18/month      |
| ECS Fargate               | 0.25 vCPU, 0.5 GB RAM | $10-15/month      |
| Application Load Balancer | -                     | $18/month         |
| S3 Storage                | ~1 GB                 | $0.02/month       |
| CloudFront                | ~100 GB transfer      | $8-10/month       |
| Route 53                  | 1 hosted zone         | $0.50/month       |
| **Total**                 |                       | **~$55-65/month** |

### Cost Saving Tips

1. **Use Spot Instances** (for non-critical environments):

   - Save 70-90% on compute costs
   - Good for dev/test environments

2. **Right-size Resources**:

   - Start small (db.t4g.micro, 0.25 vCPU)
   - Scale up based on actual usage
   - Use CloudWatch metrics to guide sizing

3. **Use S3 Lifecycle Policies**:

   ```bash
   # Move old logs to cheaper storage
   aws s3api put-bucket-lifecycle-configuration \
     --bucket my-app-logs \
     --lifecycle-configuration file://lifecycle.json
   ```

4. **Enable RDS Autoscaling** (production only):

   - Scale storage automatically
   - Avoid over-provisioning

5. **Use CloudFront Caching Effectively**:

   - Reduce origin requests
   - Lower data transfer costs

6. **Delete Unused Resources**:
   - Old ECR images
   - Unused load balancers
   - Orphaned elastic IPs
   - Unused snapshots

---

## 📝 Template Repository Structure

When creating a template repository from this project:

```
fullstack-aws-template/
├── README.md                           # Quick start guide
├── PROJECT_TEMPLATE_GUIDE.md          # This comprehensive guide
├── TEMPLATE_QUICK_START.md            # 30-minute setup guide
│
├── backend-template/                   # Spring Boot template
│   ├── src/main/java/com/example/app/
│   │   ├── api/                       # Sample controllers
│   │   ├── app/                       # Sample services
│   │   ├── domain/                    # Sample entities
│   │   ├── dto/                       # Sample DTOs
│   │   ├── security/                  # CORS + JWT config
│   │   ├── store/                     # Sample repositories
│   │   └── Application.java
│   ├── src/main/resources/
│   │   ├── application.yml
│   │   ├── application-local.yml
│   │   ├── application-aws.yml
│   │   └── db/migration/
│   │       ├── V1__Create_users_table.sql
│   │       └── V2__Create_sample_tables.sql
│   ├── Dockerfile
│   └── pom.xml
│
├── frontend-template/                  # React + Vite template
│   ├── src/
│   │   ├── components/
│   │   │   ├── Layout.tsx
│   │   │   └── ProtectedRoute.tsx
│   │   ├── contexts/
│   │   │   └── AuthContext.tsx
│   │   ├── pages/
│   │   │   ├── Login.tsx
│   │   │   └── Dashboard.tsx
│   │   ├── services/
│   │   │   ├── api.ts
│   │   │   └── authService.ts
│   │   ├── config.ts
│   │   ├── App.tsx
│   │   └── main.tsx
│   ├── package.json
│   ├── vite.config.ts
│   ├── tailwind.config.js
│   └── tsconfig.json
│
├── .github/workflows/                  # CI/CD workflows
│   ├── backend-deploy.yml
│   ├── frontend-deploy.yml
│   ├── full-stack-deploy.yml
│   ├── pr-checks.yml
│   └── README.md
│
├── infrastructure/                     # AWS setup guides
│   ├── aws-setup-checklist.md
│   ├── vpc-peering-guide.md
│   ├── task-definition-template.json
│   └── iam-policies/
│       ├── ecs-task-execution-role.json
│       └── github-actions-policy.json
│
├── scripts/                            # Automation scripts
│   ├── setup-local-rds-access.sh
│   ├── revoke-local-rds-access.sh
│   ├── deploy-backend.sh
│   ├── deploy-frontend.sh
│   └── check-deployment-status.sh
│
├── docs/                               # Detailed guides
│   ├── CORS_CONFIGURATION.md
│   ├── VPC_PEERING_SETUP.md
│   ├── DNS_SETUP.md
│   ├── CICD_SETUP.md
│   └── TROUBLESHOOTING.md
│
└── .env.example                        # Environment variables template
```

### Placeholder Replacement Strategy

When using this template, perform global search and replace:

| Placeholder       | Replace With         | Examples                    |
| ----------------- | -------------------- | --------------------------- |
| `my-app`          | Your app name        | `locum-production`          |
| `my_app`          | Snake case app name  | `locum_production`          |
| `MyApp`           | Pascal case app name | `LocumProduction`           |
| `example.com`     | Your domain          | `hktech.io`                 |
| `app.example.com` | Frontend domain      | `locum.hktech.io`           |
| `api.example.com` | API domain           | `api.locum.hktech.io`       |
| `com.example.app` | Java package         | `io.hktech.locumProduction` |
| `ACCOUNT_ID`      | AWS account ID       | `911167908209`              |
| `us-east-1`       | AWS region           | `us-west-2`                 |

---

## 🚀 Quick Start from Template (30 Minutes)

### Prerequisites

- All tools installed (Node.js 22, Java 21, Docker, AWS CLI)
- AWS account configured
- GitHub repository created
- Domain name (optional)

### Step 1: Clone and Customize (5 minutes)

```bash
# Clone template
git clone https://github.com/YOUR-ORG/fullstack-aws-template.git my-new-app
cd my-new-app

# Global search and replace (use your editor or script)
# Replace: my-app → my-new-app
# Replace: example.com → mynewdomain.com
# Replace: com.example.app → com.mycompany.mynewapp

# Update Git remote
git remote set-url origin https://github.com/YOUR-ORG/my-new-app.git
```

### Step 2: Local Development (10 minutes)

```bash
# Start PostgreSQL
docker run --name my-new-app-postgres \
  -e POSTGRES_DB=my_new_app_db \
  -e POSTGRES_USER=my_user \
  -e POSTGRES_PASSWORD=my_password \
  -p 5433:5432 \
  -d postgres:16

# Start backend
cd backend
./mvnw spring-boot:run

# In another terminal, start frontend
cd frontend
npm install
npm run dev

# Test: Open http://localhost:5173
```

### Step 3: AWS Deployment (10 minutes + wait time)

```bash
# Set your AWS profile
export AWS_PROFILE=my-profile

# Run deployment script (interactive)
./scripts/deploy-to-aws.sh

# Script will:
# 1. Create ECR repository
# 2. Build and push Docker image
# 3. Create RDS instance (10 min wait)
# 4. Create ECS cluster and service
# 5. Create ALB and target group
# 6. Set up VPC peering
# 7. Create S3 bucket and CloudFront
# 8. Configure Route 53 (if domain provided)
```

### Step 4: CI/CD Setup (5 minutes)

```bash
# Add GitHub secrets (manual step in GitHub UI)
# - AWS_ACCESS_KEY_ID
# - AWS_SECRET_ACCESS_KEY
# - VITE_API_URL

# Push to trigger first deployment
git add .
git commit -m "Initial deployment"
git push origin main

# Monitor in GitHub Actions tab
```

### Done! 🎉

Your application is now:

- ✅ Running locally
- ✅ Deployed to AWS
- ✅ Automated with CI/CD
- ✅ Monitored with health checks

---

## 📚 Additional Resources

### Official Documentation

- [Spring Boot Documentation](https://docs.spring.io/spring-boot/docs/current/reference/html/)
- [React Documentation](https://react.dev/)
- [Vite Documentation](https://vitejs.dev/)
- [AWS ECS Documentation](https://docs.aws.amazon.com/ecs/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)

### Community Resources

- [AWS Samples on GitHub](https://github.com/aws-samples)
- [Spring Boot Examples](https://github.com/spring-projects/spring-boot/tree/main/spring-boot-samples)
- [Awesome React](https://github.com/enaqx/awesome-react)

### Tools and Utilities

- [AWS Calculator](https://calculator.aws) - Estimate costs
- [DBeaver](https://dbeaver.io/) - Database GUI
- [Postman](https://www.postman.com/) - API testing
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

---

## 🎯 Success Checklist

### Local Development

- [ ] Node.js 22+ installed
- [ ] Java 21 installed
- [ ] Docker running
- [ ] PostgreSQL container running
- [ ] Backend starts successfully on http://localhost:8080
- [ ] Frontend starts successfully on http://localhost:5173
- [ ] Can login with test credentials

### AWS Infrastructure

- [ ] ECR repository created
- [ ] Docker image pushed to ECR
- [ ] RDS PostgreSQL instance running
- [ ] ECS cluster created
- [ ] ECS service running with 1+ healthy tasks
- [ ] Application Load Balancer created
- [ ] Target group health checks passing
- [ ] VPC peering configured (if using separate VPCs)
- [ ] S3 bucket created
- [ ] CloudFront distribution deployed
- [ ] Route 53 records created

### CI/CD

- [ ] GitHub secrets configured
- [ ] IAM user created with deployment permissions
- [ ] Backend deployment workflow passes
- [ ] Frontend deployment workflow passes
- [ ] PR checks workflow configured

### Production Verification

- [ ] Frontend accessible at production URL
- [ ] Backend API accessible at production URL
- [ ] Health check endpoint returns 200
- [ ] Can login with test credentials
- [ ] CORS working correctly
- [ ] CloudFront caching properly
- [ ] CloudWatch logs visible

---

## 🆘 Getting Help

### Troubleshooting Steps

1. **Check CloudWatch Logs**:

   ```bash
   aws logs tail /ecs/my-app-backend --follow
   ```

2. **Verify ECS Service**:

   ```bash
   aws ecs describe-services \
     --cluster my-app-cluster \
     --services my-app-backend-service
   ```

3. **Test Network Connectivity**:

   ```bash
   # From ECS task
   nc -zv my-app-db.xxxxx.us-east-1.rds.amazonaws.com 5432
   ```

4. **Check Security Groups**:
   ```bash
   aws ec2 describe-security-groups --group-ids sg-xxxxx
   ```

### Common Commands Reference

```bash
# Backend health check
curl https://api.example.com/actuator/health

# Frontend accessibility
curl -I https://app.example.com

# Force ECS redeployment
aws ecs update-service \
  --cluster my-app-cluster \
  --service my-app-backend-service \
  --force-new-deployment

# Invalidate CloudFront cache
aws cloudfront create-invalidation \
  --distribution-id E1234567890ABC \
  --paths "/*"

# View recent ECS events
aws ecs describe-services \
  --cluster my-app-cluster \
  --services my-app-backend-service \
  --query 'services[0].events[:5]'

# Tail CloudWatch logs
aws logs tail /ecs/my-app-backend --follow --since 10m
```

---

## 📅 Maintenance and Updates

### Regular Maintenance Tasks

**Weekly**:

- Review CloudWatch logs for errors
- Check AWS cost and usage
- Monitor application performance

**Monthly**:

- Update dependencies (npm, Maven)
- Review and rotate secrets
- Check for AWS service updates

**Quarterly**:

- Update Node.js/Java versions
- Review IAM permissions
- Audit security groups
- Load testing and performance tuning

### Update Process

**Dependency Updates**:

```bash
# Frontend
cd frontend
npm outdated
npm update
npm audit fix

# Backend
cd backend
./mvnw versions:display-dependency-updates
./mvnw versions:use-latest-releases
```

**Infrastructure Updates**:

- Review AWS best practices blog
- Check for new ECS/RDS features
- Consider upgrading instance types for better performance/cost

---

**Template Version**: 1.0.0
**Last Updated**: November 21, 2025
**Based On**: Locum Production (production deployment)
**Maintained By**: HK Tech IO

**License**: MIT (or your preferred license)

---

This template represents battle-tested architecture that has been successfully deployed to production. It includes all the lessons learned from real-world deployment challenges, particularly around VPC networking, CORS configuration, and CI/CD automation.

**Time Investment**:

- From scratch with AI agent: 28-38 hours over 5 days
- Using this template with AI agent: 12-18 hours over 2 days
- **Time saved: 60-70%**

Happy building! 🚀
