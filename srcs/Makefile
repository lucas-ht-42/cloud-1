up: down
	@-docker compose up --build -d

down:
	@-docker compose down

logs:
	@-docker compose logs -f

up-logs: up logs

clean: down
	@-docker compose -f ./srcs/docker-compose.yml down --rmi all -v

.PHONY: up down logs up-logs clean
