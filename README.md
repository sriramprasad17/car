# Car Rental Management System Backend

A Spring Boot backend application for managing car rentals with Docker deployment support.

## Features

- User authentication (signup/login)
- Spring Security integration
- MySQL database
- Docker containerization
- RESTful API

## Tech Stack

- Java 21
- Spring Boot 3.4.10
- Spring Security
- Spring Data JPA
- MySQL 8.0
- Docker & Docker Compose

## Prerequisites

- Docker Desktop installed
- Git

## Quick Start with Docker

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd car
   ```

2. **Start the application**
   ```bash
   docker-compose up -d
   ```

3. **Access the API**
   - API: http://localhost:8081
   - Health Check: http://localhost:8081/health
   - MySQL: localhost:3307

## API Endpoints

### Authentication
- `POST /auth/signup` - Register a new user
- `POST /auth/login` - Login user

### Public Endpoints
- `GET /` - API information
- `GET /health` - Health check

## Docker Commands

```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Rebuild and restart
docker-compose up -d --build
```

## Development

For local development without Docker:

1. Install MySQL and create database:
   ```sql
   CREATE DATABASE carrental;
   ```

2. Update `application.properties` with your database credentials

3. Run the application:
   ```bash
   ./mvnw spring-boot:run
   ```

## Configuration

The application uses environment variables for configuration:

- `SPRING_DATASOURCE_URL` - Database connection URL
- `SPRING_DATASOURCE_USERNAME` - Database username
- `SPRING_DATASOURCE_PASSWORD` - Database password
- `SERVER_PORT` - Server port (default: 8081)

## License

This project is for educational purposes.

