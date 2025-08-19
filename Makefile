# Python Web Server Makefile

.PHONY: help build run stop clean dev logs shell test

# Default target
help: ## Show this help message
	@echo "Python Web Server - Available commands:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'
	@echo ""

build: ## Build the Docker image
	docker build -t python-webserver .

run: ## Run the container
	docker run -d -p 8000:80 --name python-webserver python-webserver

stop: ## Stop and remove the container
	docker stop python-webserver || true
	docker rm python-webserver || true

clean: ## Clean up containers and images
	docker stop python-webserver || true
	docker rm python-webserver || true
	docker rmi python-webserver || true

dev: ## Run in development mode with volume mounting
	docker run -d -p 8000:80 -v $(PWD)/static:/app/static --name python-webserver-dev python-webserver

logs: ## Show container logs
	docker logs -f python-webserver

shell: ## Get a shell in the container
	docker exec -it python-webserver /bin/bash

test: ## Test the server locally
	python server.py &
	sleep 2
	curl -f http://localhost:8000 || (echo "Server test failed" && exit 1)
	pkill -f "python server.py"
	echo "Server test passed!"

compose-up: ## Start with docker-compose
	docker-compose up -d

compose-down: ## Stop docker-compose services
	docker-compose down

compose-logs: ## Show docker-compose logs
	docker-compose logs -f

restart: stop build run ## Rebuild and restart the container
