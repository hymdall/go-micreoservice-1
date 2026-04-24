FROM golang:1.25-alpine AS builder
WORKDIR /app
RUN apk add --no-cache git
COPY . .
RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    go mod tidy && \
    CGO_ENABLED=0 GOOS=linux go build -o go-microservice-1 ./backend

FROM alpine:latest
RUN apk add --no-cache ca-certificates curl
WORKDIR /root/
COPY --from=builder /app/go-microservice-1 .
EXPOSE 8080
CMD ["./go-microservice-1"]
