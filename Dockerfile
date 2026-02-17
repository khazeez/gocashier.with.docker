FROM golang:1.25.5 AS builder

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download


COPY . .

RUN go build -o gocashier main.go

FROM debian:bookworm-slim

WORKDIR /app

COPY --from=builder /app/gocashier .

COPY .env .env

EXPOSE 8080

CMD ["./gocashier"]