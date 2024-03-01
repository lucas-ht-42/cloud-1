include ./srcs/.env

WORDPRESS	:=	$(VOLUME)/wordpress/
MARIADB		:=	$(VOLUME)/mariadb/

up: down
	@-docker compose -f ./srcs/docker-compose.yml up -d --build

down:
	@-docker compose -f ./srcs/docker-compose.yml down

logs:
	@-docker compose -f ./srcs/docker-compose.yml logs -f

up-logs: up logs

clean: down
	@-docker compose -f ./srcs/docker-compose.yml down --rmi all -v

$(WORDPRESS):
	@mkdir -p $(WORDPRESS)

$(MARIADB):
	@mkdir -p $(MARIADB)

.PHONY: up down logs up-logs clean
