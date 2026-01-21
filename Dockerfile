FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# 1–4. Обновление apt, обновление пакетов, установка nginx, очистка apt-cache
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y nginx && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 5. Удаление содержимого /var/www
RUN rm -rf /var/www/*

# 6. Создание директорий сайта и картинок
RUN mkdir -p /var/www/company.com/img

# 7–8. Копирование index.html и img.jpg
COPY index.html /var/www/company.com/index.html
COPY img.jpg /var/www/company.com/img/img.jpg

# 9. Установка прав
# Владелец: rwx (7)
# Группа: r-x (5)
# Остальные: r-- (4)
RUN chmod -R 754 /var/www/company.com

# 10–12. Создание пользователя и группы, добавление пользователя в группу
RUN groupadd PONKRATOV
RUN useradd -m ALEXANDRO
RUN usermod -aG PONKRATOV ALEXANDRO

# 13. Назначение владельца и группы директории сайта
RUN chown -R ALEXANDRO:PONKRATOV /var/www/company.com

# 14. Замена корневой директории сайта в nginx
RUN sed -i 's|/var/www/html|/var/www/company.com|g' /etc/nginx/sites-enabled/default

# 15. Замена пользователя
RUN sed -i 's|user www-data;|user ALEXANDRO;|g' /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
