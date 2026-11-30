# _WDE_
## _WebApp Development Environment_

## Installation

_WDE_ requires [Docker](https://docs.docker.com/engine/install/) v3+ to run.

### Configure 

- Update your local hosts

**Mac OS X**

```sh
sudo vim /etc/hosts
```

**Linux**

```sh
sudo vim /etc/hosts
```

> Recommended: `/etc/hosts`

```sh
127.0.0.1 webapp.local #for client
::1       webapp.local

127.0.0.1 id.webapp.local #for server
::1       id.webapp.local
```

> Note: `Feel free to add any names you want for your local hosts`.

- Configure .env files in docker, server and client sides

> Note: `See below all options of configurations`.

```sh
make config-init
```

- Build docker containers and enable application

> Note: `At first time it could take a long time`.

```sh
make build
```

- Run application

```sh
make up
```

- Generate key for server

```sh
make key-generate
```

- Fill database
```sh
make db-migrate
make db-seed
```

## Usefull commands

- Run application

```sh
make up
```

- Refresh database

```sh
make db-refresh
```

- Disable application

```sh
make down
```

- Dive in to the server container
```sh
make dive-server
```

- Dive in to the client container
```sh
make dive-client
```

- Lint server code
```sh
make lint-server
```

- Lint fix server code
```sh
make lint-server-autofix
```

- Lint client code
```sh
make lint-server
```

- Lint fix client code
```sh
make lint-client-autofix
```

## Configurations

### Docker .env.example

- DOCKER_PREFIX

Could be of any string, using for naming of docker containers

- APP_ENV
