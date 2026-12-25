include .env
export
export MSYS_NO_PATHCONV := 1
export PROJECT_ROOT=$(shell pwd)

env-up:
	@docker compose up -d quests-postgres

env-down:
	@docker-compose down quests-postgres

env-cleanup:
	@read -p "clear volume data? data lost danger. [y/N]: " ans; \
	if [ "$$ans" = "y" ]; then \
		docker compose down quests-postgres && \
		rm -rf out/pgdata && \
		echo "volume cleared"; \
	else \
		echo "cancel clearing"; \
	fi

migrate-create:
	@if [ -z "$(seq)" ]; then \
		echo "lost argument seq example: make migrate-create seq=<seq>"; \
		exit 1; \
	fi;

	@docker compose run --rm quests-postgres-migrate \
		create \
		-ext sql \
		-dir /migrations \
		-seq "$(seq)" 

migrate-up:
	@make migrate-action action=up

migrate-down:
	@make migrate-action action=down

migrate-action:
	@if [ -z "$(action)" ]; then \
		echo "lost argument action example: make migrate-action action=<up|down>"; \
		exit 1; \
	fi;

	@docker compose run --rm quests-postgres-migrate \
		-path /migrations \
		-database postgres://${POSTGRES_USER}:${POSTGRES_PASSWORD}@quests-postgres:5432/${POSTGRES_DB}?sslmode=disable \
		"$(action)"

socat-up:
	@docker compose up -d port-forwarder

socat-down:
	@docker compose down port-forwarder
