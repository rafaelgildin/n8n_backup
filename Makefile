ifeq (,$(wildcard .env))
$(error .env file is missing. Please create one based on .env.example)
endif

include .env

CHECK_DIRS := .

clean: # Clean the virtual environment
	rm -rf .venv

setup: # Use lock to install update the packages
	uv sync --locked --all-extras

sync: # Install all packages if not installed
	uv sync --all-extras

validate-db:
	uv run python scripts/validate_db_connection.py 

docker/up: # Start Docker containers
	docker-compose up -d

docker/down: # Stop Docker containers
	docker-compose down

volumes/create: # Volume setup
	docker volume create postgres_railway_data
	docker volume create n8n_postgres_railway_data