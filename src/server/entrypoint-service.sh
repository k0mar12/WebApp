#!/bin/sh

set -e

role=${ROLE:null}
env=${ENV:production}

echo "Preparing environment..."

sleep 10

if [ "$role" = "application" ]; then
    echo "Preparing application"

    if [ "$env" = "local" ]; then
        echo "Cleaning cache"
        php artisan optimize:clear
    fi

    if [ "$env" = "production" ]; then
        echo "Caching all needed stuff"

        php artisan optimize
    fi

    php artisan package:discover
    php artisan migrate --force
    php artisan db:seed --force

    echo "Application prepared"

    exec php-fpm
fi

if [ "$role" = "queue" ]; then
    queue=${QUEUE_NAME:null}

    echo "Running queue: $queue"

    php artisan queue:work --queue="$queue" --sleep=3 --tries=3 --max-time=3600
fi

if [ "$role" = "scheduler" ]; then
    echo "Running scheduler"

    while [ true ]; do
        php artisan schedule:run
        sleep 60
    done
fi

if [ "$role" = "horizon" ]; then
    echo "Running horizon"

    php artisan horizon:terminate

    while [ true ]; do
        php artisan horizon
        echo "Horizon stopped, restarting in 3s..."
        sleep 3
    done
fi
