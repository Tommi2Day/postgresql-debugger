# Postgresql PL/pg Docker Images

[![Docker Pulls](https://img.shields.io/docker/pulls/tommi2day/postgresql-debugger.svg)](https://hub.docker.com/r/tommi2day/postgresql-debugger/)

This runs on top of the [official Postgres image](https://hub.docker.com/_/postgres), configure SSL and compiles and configure the pldebugger and adds extra extensions: 
- pgaudit
- pg_stat_statements
- pldbgapi
- passwordpolicy

### CREDITS
based on Dockerfile and scripts provided on https://github.com/ng-galien/idea-plpgdebugger/tree/233/docker

### build

```
PG_IMAGE=postgresql-debugger
DISTRO=trixie
DOCKER_USER=tommi2day
# in trixie supported postgresql versions are 16-18
PG_VERSION=18
docker build --build-arg "VERSION=${PG_VERSION}" --build-arg "DISTRO=${DISTRO}" --build-arg "INITDB=./initdb" -t "$DOCKER_USER/$PG_IMAGE:${PG_VERSION}" .
```
This will create Images for Postgresql 16 and init scripts in `./initdb`. see [build_all_local.sh](build_all_local.sh). 


if you like to install non-default extension packages (such as pgaudit), add them to the extra_packages.lst file similar. `${VERSION}` will be replaced by the build argument. Dont forget to add your `create extension` statement to the init files (see below)


### use
Use it the same way as the official PostgreSQL image, but use this one. You may add more init scripts to the initdb folder, which will copied to /docker-entrypoint-initdb.d/

```sh
# simple run
docker run -p 5514:5432 --name PG16-debug -e POSTGRES_PASSWORD=postgres -d tommi2day/postgresql-debugger:18
```

a more complete example incl. SSL, persistent data and alternative init  you can find in [run_local.sh](run_local.sh)

### see also 
- [Source Repo](https://github.com/tommi2day/postgresql-debugger)
- [IntelliJ PL/pg SQL Debugger](https://github.com/ng-galien/idea-plpgdebugger)
- [Intellij Plugin Page](https://plugins.jetbrains.com/plugin/18419-postgresql-debugger)
- [Postgresql Passwordpolicy Extension](https://github.com/eendroroy/passwordpolicy)
- [Postgresql PLDebugger Extension](https://github.com/ng-galien/pldebugger)
