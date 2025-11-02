#!make

.PHONY: help
## help: Print this help message
help:
	@echo 'Usage:'
	@sed -n 's/^##//p' ${MAKEFILE_LIST} | column -t -s ':' |  sed -e 's/^/ /'

.PHONY: setup
## setup: sets up the project - copy env file and install dependencies
setup:
	docker-compose up -d
	docker exec -it csr-world-records-app bash -c "cp .env.example .env && composer install && php artisan key:generate && php artisan migrate --seed && npm install && exit"
	@[ ! -L .git/hooks/pre-commit ] && ln -s ../../pre-commit.sample .git/hooks/pre-commit; echo "Finished"

.PHONY: run
## run: starts the docker containers and run npm run dev in the docker
run:
	docker-compose up -d
	docker exec -it csr-world-records-app bash -c "npm run dev"

.PHONY: stop
## stop: stops the docker containers
stop:
	docker-compose stop

