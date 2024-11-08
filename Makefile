.PHONY: up down migration superuser run install-plugins help

up:
	docker compose up -d

down:
	docker compose down

superuser:
	DJANGO_SUPERUSER_USERNAME=admin-dev \
	DJANGO_SUPERUSER_EMAIL=admin@example.com \
	DJANGO_SUPERUSER_PASSWORD=admin \
	python3 ./netbox/manage.py createsuperuser --noinput

migration: superuser
	python3 ./netbox/manage.py migrate

install-plugins:
	pip3 install -e ../netbox-ddns/

run:
	python3 ./netbox/manage.py runserver

help:
	@echo "Available targets:"
	@echo "  up               - Start containers (docker compose up -d)"
	@echo "  down             - Stop containers (docker compose down)"
	@echo "  superuser        - Create admin superuser"
	@echo "  migration        - Run database migrations"
	@echo "  install-plugins  - Install netbox-ddns plugin in dev mode"
	@echo "  run              - Start development server"
	@echo "  help             - Show this help"
