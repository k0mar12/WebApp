FROM node:26-alpine

WORKDIR /var/www/client

ARG APP_ENV
ARG APP_UID
ARG APP_GID

RUN apk --no-cache add shadow \
    && usermod -u $APP_UID node \
    && groupmod -g $APP_GID node \
    && apk del shadow

COPY package*.json ./
COPY entrypoint-service.sh /usr/local/bin/

RUN apk update \
    && mkdir .core \
    && npm ci \
    && npm run clean \
    && npx browserslist@latest --update-db \
    && chown -R node:node . \
    && chmod +x /usr/local/bin/entrypoint-service.sh

USER node

ENTRYPOINT ["entrypoint-service.sh"]
