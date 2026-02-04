FROM ubuntu:latest AS builder

ENV GO_VERSION=1.16

RUN apt-get update && apt-get install -y \
    curl \
    tar \
    gcc \
    adduser

RUN curl -LO https://golang.org/dl/go${GO_VERSION}.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz && \
    rm go${GO_VERSION}.linux-amd64.tar.gz

ENV PATH="/usr/local/go/bin:${PATH}"

WORKDIR /app

COPY ./example-backend/ .

RUN go build -o server

FROM debian:bullseye-slim

RUN adduser --disabled-password --gecos "" appuser

COPY --from=builder /app/server /home/appuser/server

RUN chown appuser:appuser /home/appuser/server

USER appuser

WORKDIR /home/appuser

EXPOSE 8080

CMD ["./server"]
