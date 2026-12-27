FROM php:8.2-apache

# Python ইনস্টল
RUN apt-get update && apt-get install -y python3 python3-pip curl && rm -rf /var/lib/apt/lists/*

# Python ডিপেন্ডেন্সি
COPY python-api/requirements.txt /tmp/requirements.txt
RUN pip3 install --break-system-packages -r /tmp/requirements.txt

# PHP অ্যাপ কপি
COPY php-app/ /var/www/html/
COPY php-api/ /var/www/html/api/

# Python API কপি
COPY python-api/ /app/

# Apache রিরাইট চালু
RUN a2enmod rewrite

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 80
CMD ["/start.sh"]
