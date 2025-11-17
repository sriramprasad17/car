# Car Rental Backend - Docker Deployment Guide

This guide explains how to deploy the Car Rental Management System backend using Docker.

## Prerequisites

- Docker installed on your system
- Docker Compose installed (usually comes with Docker Desktop)

## Quick Start

### 1. Build and Run with Docker Compose

The easiest way to deploy the entire stack (backend + MySQL database) is using Docker Compose:

```bash
# Build and start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down

# Stop and remove volumes (clean database)
docker-compose down -v
```

### 2. Build Docker Image Manually

If you want to build the Docker image separately:

```bash
# Build the image
docker build -t carrental-backend:latest .

# Run the container (requires MySQL to be running separately)
docker run -d \
  -p 8081:8081 \
  -e SPRING_DATASOURCE_URL=jdbc:mysql://host.docker.internal:3306/carrental \
  -e SPRING_DATASOURCE_USERNAME=root \
  -e SPRING_DATASOURCE_PASSWORD=root \
  --name carrental-backend \
  carrental-backend:latest
```

## Configuration

### Environment Variables

The application supports the following environment variables:

- `SPRING_DATASOURCE_URL`: Database connection URL (default: `jdbc:mysql://localhost:3306/carrental`)
- `SPRING_DATASOURCE_USERNAME`: Database username (default: `root`)
- `SPRING_DATASOURCE_PASSWORD`: Database password (default: `root`)
- `SPRING_JPA_HIBERNATE_DDL_AUTO`: Hibernate DDL mode (default: `update`)
- `SPRING_JPA_SHOW_SQL`: Show SQL queries (default: `true`)
- `SERVER_PORT`: Server port (default: `8081`)

### Docker Compose Services

- **mysql**: MySQL 8.0 database server
  - Port: `3306`
  - Database: `carrental`
  - Username: `root`
  - Password: `root`
  - Data persisted in Docker volume: `mysql_data`

- **backend**: Spring Boot application
  - Port: `8081`
  - Automatically connects to MySQL service
  - Waits for MySQL to be healthy before starting

## Accessing the Application

Once the containers are running:

- Backend API: `http://localhost:8081`
- MySQL Database: `localhost:3306`

## Troubleshooting

### Check Container Status

```bash
docker-compose ps
```

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f mysql
```

### Restart Services

```bash
docker-compose restart
```

### Clean Start (Remove volumes)

```bash
docker-compose down -v
docker-compose up -d
```

## Development

For local development without Docker:

1. Ensure MySQL is running locally on port 3306
2. Create database: `CREATE DATABASE carrental;`
3. Run: `./mvnw spring-boot:run`

## Production Considerations

For production deployment, consider:

1. Change default database passwords
2. Use secrets management for sensitive data
3. Configure proper JPA DDL mode (`validate` instead of `update`)
4. Set up proper logging
5. Configure health checks and monitoring
6. Use reverse proxy (nginx) for SSL/TLS termination

