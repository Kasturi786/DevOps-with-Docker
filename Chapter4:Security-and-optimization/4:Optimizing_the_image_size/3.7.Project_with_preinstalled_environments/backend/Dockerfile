FROM golang:1.24

EXPOSE 8080

WORKDIR /myproject

COPY ./example-backend .

RUN go build && \
    adduser appuser && \
    rm -rf cache common controller go.md go.sum pgconnection router

USER appuser

CMD ["./server"]
