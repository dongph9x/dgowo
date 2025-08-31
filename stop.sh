#!/bin/bash

# Discord OwO Bot Docker Stop Script

echo "🛑 Stopping Discord OwO Bot..."

# Dừng và xóa containers
docker-compose down

echo "✅ Discord OwO Bot stopped successfully!"

# Hỏi người dùng có muốn xóa volumes không
read -p "🗑️  Do you want to remove volumes? This will delete all data (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗑️  Removing volumes..."
    docker-compose down -v
    echo "✅ Volumes removed!"
else
    echo "💾 Volumes preserved. Data will be kept for next startup."
fi

echo "👋 Goodbye!"
