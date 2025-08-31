# Discord OwO Bot - Docker Setup

Hướng dẫn cài đặt và chạy Discord OwO Bot bằng Docker Compose.

## 📋 Yêu cầu

- Docker
- Docker Compose
- Discord Bot Token

## 🚀 Cài đặt nhanh

### 1. Clone repository
```bash
git clone <repository-url>
cd Discord-OwO-Bot
```

### 2. Cấu hình môi trường
```bash
# Tạo file secret/env từ mẫu (nếu chưa có)
cp secret/env.example secret/env

# Chỉnh sửa file secret/env với thông tin của bạn
nano secret/env
```

### 3. Cấu hình Discord Bot Token
Trong file `secret/env`, thay thế:
```
BOT_TOKEN=BOT_TOKEN_GOES_HERE
```
bằng token thực tế của bạn.

### 4. Khởi động bot
```bash
# Cấp quyền thực thi cho scripts
chmod +x start.sh stop.sh

# Khởi động bot
./start.sh
```

## 🔧 Cấu hình chi tiết

### File secret/env
Cấu hình file `secret/env` với nội dung sau:

```env
BOT_TOKEN=your_actual_bot_token
CLIENT_ID=your_client_id
CLIENT_SECRET=your_client_secret

MYSQL_HOST=mysql
MYSQL_USER=owo_user
MYSQL_PASS=your_mysql_password

REDIS_HOST=redis
REDIS_PASS=your_redis_password

SHARDER_PORT=3000
SHARDER_HOST=localhost
SHARDER_SERVER=owo-bot
SHARDER_PASS=your_sharder_password
```

### Các biến môi trường quan trọng

| Biến | Mô tả | Bắt buộc |
|------|-------|----------|
| `BOT_TOKEN` | Discord Bot Token | ✅ |
| `CLIENT_ID` | Discord Client ID | ✅ |
| `CLIENT_SECRET` | Discord Client Secret | ✅ |
| `MYSQL_PASS` | MySQL Password | ✅ |
| `REDIS_PASS` | Redis Password | ❌ |

## 🐳 Docker Services

### Services chính
- **discord-bot**: Bot Discord chính
- **mysql**: Database MySQL
- **redis**: Cache Redis

### Services tùy chọn (monitoring)
- **influxdb**: Metrics database
- **grafana**: Monitoring dashboard

## 📊 Monitoring

Để chạy với monitoring:
```bash
docker-compose --profile monitoring up -d
```

Truy cập:
- Grafana: http://localhost:3001 (admin/admin)
- InfluxDB: http://localhost:8086

## 🛠️ Lệnh hữu ích

### Khởi động
```bash
# Khởi động tất cả services
docker-compose up -d

# Khởi động với monitoring
docker-compose --profile monitoring up -d

# Build lại image
docker-compose up --build -d
```

### Dừng
```bash
# Dừng services
docker-compose down

# Dừng và xóa volumes
docker-compose down -v
```

### Logs
```bash
# Xem logs bot
docker-compose logs -f discord-bot

# Xem logs tất cả services
docker-compose logs -f

# Xem logs MySQL
docker-compose logs -f mysql
```

### Database
```bash
# Kết nối MySQL
docker-compose exec mysql mysql -u owo_user -p owo_bot

# Backup database
docker-compose exec mysql mysqldump -u owo_user -p owo_bot > backup.sql

# Restore database
docker-compose exec -T mysql mysql -u owo_user -p owo_bot < backup.sql
```

## 🔍 Troubleshooting

### Bot không kết nối được Discord
1. Kiểm tra `BOT_TOKEN` trong file `secret/env`
2. Đảm bảo bot có quyền cần thiết
3. Kiểm tra logs: `docker-compose logs discord-bot`

### Database connection error
1. Kiểm tra `MYSQL_PASS` và `MYSQL_USER`
2. Đảm bảo MySQL container đã khởi động
3. Kiểm tra logs: `docker-compose logs mysql`

### Redis connection error
1. Kiểm tra `REDIS_PASS` (có thể để trống)
2. Kiểm tra logs: `docker-compose logs redis`

### Canvas build error
Nếu gặp lỗi build canvas:
```bash
# Xóa image và build lại
docker-compose down
docker rmi discord-owo-bot_discord-bot
docker-compose up --build -d
```

## 📁 Cấu trúc thư mục

```
Discord-OwO-Bot/
├── docker-compose.yml      # Docker Compose config
├── Dockerfile             # Bot container config
├── .dockerignore          # Docker ignore rules
├── .env.example           # Environment template (for reference)
├── start.sh               # Startup script
├── stop.sh                # Stop script
├── logs/                  # Log files
└── secret/                # Secret files
    ├── env                # Main environment file
    ├── env.example        # Environment template
    ├── CREATE-OWO-TABLES.sql
    └── OWO-TABLE-DATA.sql
```

## 🔐 Bảo mật

- Không commit file `.env` vào git
- Sử dụng strong passwords cho database
- Chỉ expose ports cần thiết
- Sử dụng Docker secrets cho production

## 📈 Production

Cho production, khuyến nghị:
- Sử dụng Docker secrets
- Cấu hình SSL/TLS
- Setup backup strategy
- Monitoring và alerting
- Load balancing nếu cần
