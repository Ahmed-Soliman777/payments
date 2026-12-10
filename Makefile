# Database migrations. Pick another service with SERVICE=auth, for example.

DB_URL  ?= postgres://payments:payments@localhost:5432/payments?sslmode=disable
MIGRATE := migrate -path db/wallet/migrations -database "$(DB_URL)"

.PHONY: migrate-up migrate-down migrate-version migrate-new

migrate-up:
	@$(MIGRATE) up

migrate-down:
	@$(MIGRATE) down 1

migrate-version:
	@$(MIGRATE) version

migrate-new:
	@test -n "$(name)" || (echo "usage: make migrate-new name=add_something" && exit 1)
	migrate create -ext sql -dir db/wallet/migrations -seq $(name)
