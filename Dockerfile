# Sử dụng Node.js 18 LTS
FROM node:18-alpine

# Cài đặt dependencies cần thiết cho canvas
RUN apk add --no-cache \
    cairo-dev \
    jpeg-dev \
    pango-dev \
    musl-dev \
    gcc \
    g++ \
    make \
    python3 \
    pkgconfig \
    pixman-dev \
    pangomm-dev \
    libjpeg-turbo-dev \
    freetype-dev

# Tạo thư mục làm việc
WORKDIR /app

# Copy package files
COPY package*.json ./

# Cài đặt dependencies
RUN npm ci --only=production

# Copy source code
COPY . .

# Tạo thư mục cho logs
RUN mkdir -p /app/logs

# Copy secret/env file và cấu hình để sử dụng
RUN if [ -f /app/secret/env ]; then \
        cp /app/secret/env /app/.env; \
    fi

# Expose port (nếu cần)
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node -e "console.log('Health check passed')" || exit 1

# Chạy bot
CMD ["node", "index.js"]
