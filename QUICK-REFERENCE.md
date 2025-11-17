# Quick Reference - Commands Cheat Sheet

## 🚀 Quick Start

```bash
# Navigate to project
cd /Users/sriramprasadkottha/carrental-backend

# Start everything
docker-compose up -d

# View logs
docker-compose logs -f

# Stop everything
docker-compose down
```

## 📦 Docker Commands

| Command | Description |
|---------|-------------|
| `docker-compose up -d` | Start all services in background |
| `docker-compose down` | Stop all services |
| `docker-compose ps` | Show running containers |
| `docker-compose logs -f` | Follow logs from all services |
| `docker-compose logs -f backend` | Follow backend logs only |
| `docker-compose build` | Rebuild images |
| `docker-compose restart` | Restart all services |
| `docker-compose down -v` | Stop and remove volumes |

## 🔍 Monitoring

```bash
# Check container status
docker-compose ps

# View real-time logs
docker-compose logs -f backend

# Check resource usage
docker stats carrental-backend carrental-mysql
```

## 🧪 Testing Endpoints

```bash
# Root endpoint
curl http://localhost:8081/

# Health check
curl http://localhost:8081/health

# Signup
curl -X POST http://localhost:8081/auth/signup \
  -H "Content-Type: application/json" \
  -d '{"username":"test","email":"test@example.com","password":"password123"}'

# Login
curl -X POST http://localhost:8081/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"test","password":"password123"}'
```

## 🗄️ Database Access

```bash
# Connect to MySQL from host
mysql -h localhost -P 3307 -u root -proot carrental

# Connect from Docker container
docker exec -it carrental-mysql mysql -u root -proot carrental
```

## 🔧 Troubleshooting

```bash
# Check if Docker is running
docker info

# Check port usage
lsof -i :8081
lsof -i :3307

# View container logs
docker logs carrental-backend
docker logs carrental-mysql

# Restart a specific service
docker-compose restart backend
```

## 📝 Git Commands

```bash
# Check status
git status

# Add changes
git add .

# Commit
git commit -m "Your message"

# Push to GitHub
git push

# View commit history
git log --oneline -10
```

## 🌐 Access Points

- **API**: http://localhost:8081
- **Health**: http://localhost:8081/health
- **MySQL**: localhost:3307
- **GitHub**: https://github.com/sriramprasad17/car

