FROM php:8.1-alpine

ENV PATH="/usr/local/lib/fusion:$PATH"

ARG LABEL_VERSION

RUN if [ -z "$LABEL_VERSION" ]; then \
    echo "Missing required build argument: LABEL_VERSION" && \
    echo "--build-arg LABEL_VERSION=<semver>" && \
    exit 1; \
  fi

LABEL version=$LABEL_VERSION

COPY fusion/ /usr/local/lib/fusion
COPY 1.0/docker-entrypoint.sh /usr/local/bin/

RUN apk add --no-cache libzip-dev jq && \
  METADATA_VERSION=$(cat /usr/local/lib/fusion/fusion.json | jq -r '.version') && \
  set -x && \
  if [[ "$LABEL_VERSION" != "$METADATA_VERSION" ]]; then \
    echo "Label version differs from metadata version" && \
    exit 1; \
  fi && \
  apk del jq && \
  echo "export PATH=$PATH" >> /etc/profile && \
  chmod +x /usr/local/bin/docker-entrypoint.sh && \
  chmod -R 777 /usr/local/lib/fusion && \
  docker-php-ext-configure zip && \
  docker-php-ext-install zip

ENTRYPOINT ["docker-entrypoint.sh"]

CMD ["fusion"]