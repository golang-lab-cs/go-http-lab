.PHONY: format vet test race check run

format:
	gofmt -w .

vet:
	go vet ./...

test:
	go test -v ./...

race:
	go test -race ./...

check: format vet test race

run:
	go run ./cmd/server
