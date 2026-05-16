# Use Ubuntu 22.04 as base
FROM ubuntu:22.04

# Avoid interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Install dependencies: MySQL, Java 17, Maven, Node.js, Nginx, and utilities
RUN apt-get update && apt-get install -y \
    mysql-server-8.0 \
    openjdk-17-jdk \
    maven \
    curl \
    nginx \
    gnupg \
    && curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy all project files
COPY . .

# Build Backend
RUN cd backend && mvn clean package -DskipTests -s settings.xml

# Build Frontend
RUN cd frontend && npm install && npm run build

# Configure Nginx
COPY nginx.conf /etc/nginx/sites-available/default

# Prepare entrypoint script
RUN chmod +x entrypoint.sh

# Expose ports
# Frontend: 32755
# Backend: 12755
# MySQL: 13606
EXPOSE 32755 12755 13606

# Start MySQL and services
ENTRYPOINT ["/app/entrypoint.sh"]
