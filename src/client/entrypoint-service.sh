#!/bin/sh

set -e

env=${APP_ENV:local}

if [ "$env" = "local" ]; then
    echo "Running client in local environment"
    npm run dev
fi

if [ "$env" = "production" ]; then
    echo "Running client in production environment"
    npm run build
    node .core/.output/server/index.mjs
fi

exec $*
