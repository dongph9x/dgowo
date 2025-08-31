#!/bin/bash

# Discord OwO Bot Docker Startup Script

echo "🚀 Starting Discord OwO Bot with Docker Compose..."

# Kiểm tra xem Docker có đang chạy không
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Kiểm tra xem file secret/env có tồn tại không
if [ ! -f secret/env ]; then
    echo "❌ secret/env file not found. Please create it with your bot configuration."
    echo "   You can copy from secret/env.example if available."
    exit 1
fi

# Kiểm tra xem BOT_TOKEN có được cấu hình không
if grep -q "BOT_TOKEN_GOES_HERE" secret/env; then
    echo "❌ Please configure your Discord bot token in secret/env file"
    echo "   Replace 'BOT_TOKEN_GOES_HERE' with your actual bot token"
    exit 1
fi

# Tạo thư mục logs nếu chưa có
mkdir -p logs

# Build và khởi động services
echo "🔨 Building and starting services..."
docker-compose up --build -d

# Kiểm tra trạng thái services
echo "📊 Checking service status..."
sleep 10
docker-compose ps

echo "✅ Discord OwO Bot is starting up!"
echo "📝 Check logs with: docker-compose logs -f discord-bot"
echo "🛑 Stop with: docker-compose down"
