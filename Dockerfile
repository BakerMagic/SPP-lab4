FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Устанавливаем веб-сервер (nginx) и СУБД (PostgreSQL)
RUN apt update && \
    apt install -y nginx postgresql postgresql-contrib && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

# Создаём файл-маркер
RUN echo "Docker image with nginx and PostgreSQL installed." > /READY.txt

# Порт веб-сервера
EXPOSE 80

# Просто запускаем nginx в foreground (PostgreSQL не запускаем, но он установлен)
CMD ["nginx", "-g", "daemon off;"]
