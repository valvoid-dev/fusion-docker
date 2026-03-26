FROM php:8.5-alpine

ARG LABEL_VERSION

RUN if [ -z "$LABEL_VERSION" ]; then \
    echo "Missing required build argument: LABEL_VERSION" && \
    echo "--build-arg LABEL_VERSION=<semver>" && \
    exit 1; \
  fi

LABEL version=$LABEL_VERSION

COPY fusion/ /opt/valvoid/fusion
COPY 2.0/docker-entrypoint.sh /usr/local/bin/docker-fusion-entrypoint.sh

RUN apk add --no-cache libzip-dev jq && \
  METADATA_VERSION=$(cat /opt/valvoid/fusion/fusion.json | jq -r '.version') && \
  set -x && \
  if [[ "$LABEL_VERSION" != "$METADATA_VERSION" ]]; then \
    echo "Label version differs from metadata version" && \
    exit 1; \
  fi && \
  apk del jq && \
  chmod +x /usr/local/bin/docker-fusion-entrypoint.sh && \
  chmod +x /opt/valvoid/fusion/fusion && \
  ln -s /opt/valvoid/fusion/fusion /usr/local/bin/fusion && \
  docker-php-ext-configure zip && \
  docker-php-ext-install zip

ENTRYPOINT ["docker-fusion-entrypoint.sh"]

CMD ["fusion"]