FROM golang:1.24-alpine AS builder

WORKDIR /app

COPY ./example-backend .

RUN go build -ldflags="-s -w" -o server

FROM scratch

COPY --from=builder /app/server /server

EXPOSE 8080

ENTRYPOINT ["/server"]
