COMPOSE ?= docker compose

.PHONY: init up down restart logs ps health clean

init:
	@test -f .env || (cp .env.example .env && echo "Created .env - edit the password!")
	@mkdir -p data

up: init
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

restart:
	$(COMPOSE) restart

logs:
	$(COMPOSE) logs -f file-storage

ps:
	$(COMPOSE) ps

health:
	@docker inspect --format '{{.State.Health.Status}}' file-storage

clean:
	$(COMPOSE) down -v
	@echo "Data in ./data is kept. Remove it manually: rm -rf data"
