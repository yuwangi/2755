#!/bin/bash
set -e

# Configure MySQL Port robustly by creating an override config
cat <<EOF > /etc/mysql/mysql.conf.d/99-custom-port.cnf
[mysqld]
port = 13606
bind-address = 0.0.0.0
character-set-server = utf8mb4
collation-server = utf8mb4_unicode_ci
EOF

# Ensure MySQL socket directory exists
mkdir -p /var/run/mysqld
chown mysql:mysql /var/run/mysqld

# Start MySQL in safe mode to initialize
echo "Starting MySQL in safe mode for initialization..."
mysqld_safe --skip-grant-tables --skip-networking &

# Wait for MySQL socket to be created
echo "Waiting for MySQL socket..."
MAX_RETRIES=30
RETRIES=0
while [ ! -S /var/run/mysqld/mysqld.sock ]; do
    if [ $RETRIES -ge $MAX_RETRIES ]; then
        echo "MySQL socket not found after $MAX_RETRIES seconds. Exiting."
        exit 1
    fi
    sleep 1
    RETRIES=$((RETRIES+1))
done
echo "MySQL socket found!"

# Initialize Database and set root password
echo "Initializing database and setting root password..."
mysql <<EOF
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root';
CREATE USER IF NOT EXISTS 'root'@'%' IDENTIFIED WITH mysql_native_password BY 'root';
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' WITH GRANT OPTION;
CREATE DATABASE IF NOT EXISTS book_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
FLUSH PRIVILEGES;
EOF

# Kill the safe mode process
echo "Restarting MySQL in normal mode..."
pkill mysqld || true
sleep 5

# Start MySQL normally
service mysql start

# Wait for MySQL to be ready on the new port
until mysqladmin ping -h"127.0.0.1" -P13606 -uroot -proot --silent; do
    echo "Waiting for MySQL on port 13606..."
    sleep 2
done

# Run schema.sql
if [ -f "/app/backend/src/main/resources/schema.sql" ]; then
    mysql -h127.0.0.1 -P13606 -u root -proot --default-character-set=utf8mb4 book_system < /app/backend/src/main/resources/schema.sql
fi

# Start Backend
echo "Starting Backend..."
JAR_FILE=$(ls -S /app/backend/target/*.jar | head -n 1)
echo "Executing JAR: $JAR_FILE"

export SPRING_DATASOURCE_URL="jdbc:mysql://127.0.0.1:13606/book_system?useUnicode=true&characterEncoding=utf-8&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Shanghai"

# 启动 Java 服务，不重定向日志，使其直接输出到 docker logs
java -jar "$JAR_FILE" \
    --server.port=12755 \
    --spring.datasource.url="$SPRING_DATASOURCE_URL" \
    --spring.datasource.username=root \
    --spring.datasource.password=root &

echo "Backend is starting in background..."

# Start Nginx
echo "Starting Nginx..."
nginx -g "daemon off;"
