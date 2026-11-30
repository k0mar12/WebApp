include .env

.PHONY: build up down

#Build application
build:
	docker compose build

#Build server
build-server:
	docker compose build server

#Build client
build-client:
	docker compose build client

rebuild-client:
	docker compose build client
	docker compose up -d --no-deps --force-recreate --renew-anon-volumes client

#Up application
up:
	docker compose --compatibility up -d --remove-orphans

#Down application
down:
	docker compose down -v --remove-orphans

#Restart application
restart: down up

#Shut down, build, configure and run project
rebuild: down build up

#Generate key for server
key-generate:
	docker exec ${DOCKER_PREFIX}_server php artisan key:generate

#Migrate database
db-migrate:
	docker exec ${DOCKER_PREFIX}_server php artisan migrate

#Seed database
db-seed:
	docker exec ${DOCKER_PREFIX}_server php artisan db:seed

#Fresh db values
db-fresh:
	docker exec ${DOCKER_PREFIX}_server sh -c \
    "php artisan config:cache ; php artisan migrate:fresh ; php artisan db:seed"

# Make DB backup
db-backup:
	mkdir -p backup
	docker exec -e PGPASSWORD='${DB_PASSWORD}' ${DOCKER_PREFIX}_postgres \
		pg_dump -U ${DB_USERNAME} -d ${DB_DATABASE} \
		> backup/${DB_DATABASE}_$$(date +%Y%m%d%H%M%S).sql

# Restore DB from backup
db-revert:
	docker exec -i -e PGPASSWORD='${DB_PASSWORD}' ${DOCKER_PREFIX}_postgres \
		psql -v ON_ERROR_STOP=1 -U ${DB_USERNAME} -d ${DB_DATABASE} \
		< backup/$(backup).sql

#Dive in to the server container
dive-server:
	docker exec -it ${DOCKER_PREFIX}_server /bin/sh

#Dive in to the server container
dive-client:
	docker exec -it ${DOCKER_PREFIX}_client /bin/sh

#Create from scratch ssl certs
ssl-create:
	docker compose --profile certbot run --rm \
		certbot certonly --webroot --webroot-path=/var/domains/certs --email ${SSL_EMAIL} --agree-tos --no-eff-email -d ${SSL_DOMAINS}

#Renew ssl certs
ssl-renew:
	docker compose --profile certbot run --rm certbot renew --dry-run \
    && docker-compose exec nginx nginx -s reload

#Lint client
lint-client:
	docker exec ${DOCKER_PREFIX}_client npm run lint

#Lint client with autofix option
lint-client-autofix:
	docker exec ${DOCKER_PREFIX}_client npm run lint -- --fix

#Run server lint
lint-server:
	docker exec ${DOCKER_PREFIX}_server composer lint

#Run server lint with auto-fix option
lint-server-autofix:
	docker exec ${DOCKER_PREFIX}_server composer lint-autofix

#Run server tests
test-server:
	docker exec ${DOCKER_PREFIX}_server php artisan test

#Cache configs and restart queues
optimize:
	docker exec ${DOCKER_PREFIX}_server php artisan optimize
	docker exec ${DOCKER_PREFIX}_horizon php artisan horizon:terminate

optimize-clear:
	docker exec ${DOCKER_PREFIX}_server php artisan optimize:clear
	docker exec ${DOCKER_PREFIX}_horizon php artisan horizon:terminate
