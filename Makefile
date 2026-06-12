up:
	docker compose up -d

down:
	docker compose down

restart: down up

rebuild:
	docker compose up -d --build

shell:
	docker compose exec dev bash

logs:
	docker compose logs -f

status:
	docker ps --filter name=fcc-dev --format "table {{.Names}}\t{{.Ports}}\t{{.Status}}"

fcc-logs:
	docker exec fcc-dev tail -f /var/log/fcc-server.log

