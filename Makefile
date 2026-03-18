LOCAL_BIN=./bin

.PHONY: run
run:
	CGO_ENABLED=0 go run .

.PHONY: build
build:
	CGO_ENABLED=0 go build -o $(LOCAL_BIN)/domainmapper .

.PHONY: lint
lint:
	golangci-lint run ./...

.PHONY: test
test:
	go test -v -shuffle=on -count=2 -short -cover ./...

.PHONY: test-race
test-race:
	go test -race ./...

.PHONY: clean-bin
clean-bin:
	rm -fr $(LOCAL_BIN)
