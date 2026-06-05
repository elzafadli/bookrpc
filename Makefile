.PHONY: proto clean tidy help

## proto: Compile protobuf file(s) into Go code
proto:
	protoc --go_out=. --go_opt=module=github.com/elzafadli/bookrpc --go-grpc_out=. --go-grpc_opt=module=github.com/elzafadli/bookrpc *.proto

## clean: Remove all generated .pb.go files in pb/ folder
clean:
	rm -f pb/*.pb.go

## tidy: Run go mod tidy to clean up dependencies
tidy:
	go mod tidy

## help: Show help information
help: Makefile
	@echo
	@echo " Choose a command to run:"
	@echo
	@sed -n 's/^##//p' $< | column -t -s ':' |  sed -e 's/^/ /'
	@echo
