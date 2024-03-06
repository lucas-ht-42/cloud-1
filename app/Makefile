up: down
	@-docker compose up --build -d

down:
	@-docker compose down

logs:
	@-docker compose logs -f

up-logs: up logs

clean: down
	@-docker compose down --rmi all -v

re: clean up

.PHONY: up down logs up-logs clean re
