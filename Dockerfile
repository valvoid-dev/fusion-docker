FROM php:8-alpine

ENV PATH="/usr/local/lib/fusion:$PATH"

# generic
# pipeline artifact or
# local dev
COPY fusion /usr/local/lib/fusion
COPY docker-entrypoint.sh /usr/local/bin/

# allocate less memory
# use the zip extension for package archives instead of phar
RUN apk add --no-cache libzip-dev && \
    echo "export PATH=$PATH" >> /etc/profile && \
    chmod +x /usr/local/bin/docker-entrypoint.sh && \
    chmod -R 777 /usr/local/lib/fusion && \
    docker-php-ext-configure zip && \
    docker-php-ext-install zip

ENTRYPOINT ["docker-entrypoint.sh"]

CMD ["fusion"]