# Setup Commands Documentation

This document contains all the commands executed to set up and deploy the Car Rental Management System Backend with Docker.

## Table of Contents
1. [Initial Setup](#initial-setup)
2. [Docker Configuration](#docker-configuration)
3. [Application Configuration](#application-configuration)
4. [Docker Deployment](#docker-deployment)
5. [GitHub Repository Setup](#github-repository-setup)

---

## Initial Setup

### 1. Clone the Repository
```bash
git clone https://github.com/suneethabulla/carrental-backend.git
cd carrental-backend
```

### 2. Check Project Structure
```bash
ls -la
find src -name "*.java" -o -name "*.properties"
```

---

## Docker Configuration

### 3. Create Docker Compose File
Created `docker-compose.yml` with MySQL and Backend services:
```yaml
services:
  mysql:
    image: mysql:8.0
    container_name: carrental-mysql
    environment:
      MYSQL_ROOT_PASSWORD: root
      MYSQL_DATABASE: carrental
    ports:
      - "3307:3306"
    volumes:
      - mysql_data:/var/lib/mysql
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "localhost"]
      interval: 10s
      timeout: 5s
      retries: 5

  backend:
    build:
      context: .
      dockerfile: Dockerfile
    container_name: carrental-backend
    environment:
      SPRING_DATASOURCE_URL: jdbc:mysql://mysql:3306/carrental
      SPRING_DATASOURCE_USERNAME: root
      SPRING_DATASOURCE_PASSWORD: root
      SPRING_JPA_HIBERNATE_DDL_AUTO: update
      SPRING_JPA_SHOW_SQL: "true"
      SERVER_PORT: 8081
    ports:
      - "8081:8081"
    depends_on:
      mysql:
        condition: service_healthy
    restart: unless-stopped
```

### 4. Create .dockerignore
```bash
# Created .dockerignore file
target/
.mvn/wrapper/maven-wrapper.jar
.git
.gitignore
.idea
*.iml
*.iws
*.ipr
.vscode
.DS_Store
```

---

## Application Configuration

### 5. Update application.properties
Modified `src/main/resources/application.properties` to support environment variables:
```properties
spring.application.name=carrental
spring.datasource.url=${SPRING_DATASOURCE_URL:jdbc:mysql://localhost:3306/carrental}
spring.datasource.username=${SPRING_DATASOURCE_USERNAME:root}
spring.datasource.password=${SPRING_DATASOURCE_PASSWORD:root}
spring.jpa.hibernate.ddl-auto=${SPRING_JPA_HIBERNATE_DDL_AUTO:update}
spring.jpa.show-sql=${SPRING_JPA_SHOW_SQL:true}
server.port=${SERVER_PORT:8081}
```

### 6. Create HomeController
Created `src/main/java/com/klu/carrental/controller/HomeController.java`:
```java
@RestController
public class HomeController {
    @GetMapping("/")
    public ResponseEntity<Map<String, Object>> home() {
        // Returns API information
    }
    
    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> health() {
        // Returns health status
    }
}
```

### 7. Update SecurityConfig
Modified `src/main/java/com/klu/carrental/security/SecurityConfig.java` to allow:
- `/` endpoint
- `/health` endpoint
- `/auth/**` endpoints

---

## Docker Deployment

### 8. Build Docker Images
```bash
cd /Users/sriramprasadkottha/carrental-backend
docker-compose build
```

### 9. Start Services
```bash
docker-compose up -d
```

### 10. Check Container Status
```bash
docker-compose ps
```

### 11. View Logs
```bash
# View all logs
docker-compose logs -f

# View backend logs only
docker-compose logs -f backend

# View MySQL logs only
docker-compose logs -f mysql
```

### 12. Test the Application
```bash
# Test root endpoint
curl http://localhost:8081/

# Test health endpoint
curl http://localhost:8081/health

# Test auth endpoint
curl -X POST http://localhost:8081/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"test","password":"test"}'
```

### 13. Stop Services
```bash
docker-compose down
```

### 14. Stop and Remove Volumes (Clean Database)
```bash
docker-compose down -v
```

### 15. Rebuild and Restart
```bash
docker-compose down
docker-compose build
docker-compose up -d
```

---

## GitHub Repository Setup

### 16. Update .gitignore
Added Docker-related entries:
```gitignore
### Docker ###
*.log
.docker/
docker-compose.override.yml

### Environment ###
.env
.env.local
```

### 17. Stage All Changes
```bash
git add .
```

### 18. Commit Changes
```bash
git commit -m "Add Docker deployment configuration and HomeController

- Added docker-compose.yml for MySQL and backend services
- Added Dockerfile for multi-stage build
- Added HomeController for root endpoint
- Updated SecurityConfig to allow /health endpoint
- Updated application.properties to support environment variables
- Added deployment scripts and documentation"
```

### 19. Remove Old Remote
```bash
git remote remove origin
```

### 20. Add New GitHub Remote
```bash
git remote add origin https://github.com/sriramprasad17/car.git
```

### 21. Set Main Branch
```bash
git branch -M main
```

### 22. Push to GitHub
```bash
git push -u origin main
```

---

## Useful Docker Commands Reference

### Container Management
```bash
# List running containers
docker ps

# List all containers
docker ps -a

# View container logs
docker logs carrental-backend
docker logs carrental-mysql

# Execute command in container
docker exec -it carrental-backend sh
docker exec -it carrental-mysql mysql -u root -p

# Stop container
docker stop carrental-backend

# Start container
docker start carrental-backend

# Remove container
docker rm carrental-backend

# Remove image
docker rmi carrental-backend-backend
```

### Docker Compose Commands
```bash
# Build services
docker-compose build

# Start services in background
docker-compose up -d

# Start services with logs
docker-compose up

# Stop services
docker-compose down

# Stop and remove volumes
docker-compose down -v

# Restart services
docker-compose restart

# View logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f backend

# Rebuild and restart
docker-compose up -d --build

# Check service status
docker-compose ps
```

### Database Access
```bash
# Connect to MySQL from host
mysql -h localhost -P 3307 -u root -p

# Connect from within Docker network
docker exec -it carrental-mysql mysql -u root -proot carrental
```

---

## Troubleshooting Commands

### Check Docker Status
```bash
docker info
docker version
```

### Check Port Usage
```bash
# Check if port 8081 is in use
lsof -i :8081

# Check if port 3306/3307 is in use
lsof -i :3307
```

### View Container Resource Usage
```bash
docker stats carrental-backend carrental-mysql
```

### Clean Up Docker
```bash
# Remove unused containers
docker container prune

# Remove unused images
docker image prune

# Remove unused volumes
docker volume prune

# Remove everything unused
docker system prune -a
```

---

## Project Structure After Setup

```
carrental-backend/
├── .dockerignore
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── deploy.sh
├── setup-github.sh
├── create-github-repo.sh
├── README.md
├── README-DOCKER.md
├── SETUP-COMMANDS.md (this file)
├── pom.xml
├── mvnw
├── mvnw.cmd
└── src/
    └── main/
        ├── java/com/klu/carrental/
        │   ├── controller/
        │   │   ├── AuthController.java
        │   │   └── HomeController.java
        │   ├── security/
        │   │   └── SecurityConfig.java
        │   └── ...
        └── resources/
            └── application.properties
```

---

## Summary

### What Was Accomplished:
1. ✅ Cloned the original carrental-backend repository
2. ✅ Created Docker configuration (Dockerfile, docker-compose.yml)
3. ✅ Updated application configuration for Docker environment
4. ✅ Added HomeController for root and health endpoints
5. ✅ Updated SecurityConfig to allow public endpoints
6. ✅ Built and deployed application using Docker Compose
7. ✅ Created new GitHub repository (sriramprasad17/car)
8. ✅ Pushed all code to GitHub

### Services Running:
- **Backend API**: http://localhost:8081
- **MySQL Database**: localhost:3307
- **Health Check**: http://localhost:8081/health

### Repository:
- **GitHub URL**: https://github.com/sriramprasad17/car
- **Branch**: main
- **Status**: All code pushed successfully

---

*Last updated: $(date)*

