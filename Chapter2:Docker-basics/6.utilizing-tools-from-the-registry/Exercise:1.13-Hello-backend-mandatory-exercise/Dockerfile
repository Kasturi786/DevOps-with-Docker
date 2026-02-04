# Use Ubuntu as the base image
FROM ubuntu:latest
# Set environment variables to avoid prompts during installation
ENV DEBIAN_FRONTEND=noninteractive
ENV GO_VERSION=1.16
ENV REQUEST_ORIGIN=http://172.18.153.216:5000
# Install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    tar \
    gcc
# Download and install Go
RUN curl -LO https://golang.org/dl/go${GO_VERSION}.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz && \
    rm go${GO_VERSION}.linux-amd64.tar.gz
# Set Go environment variables
ENV PATH="/usr/local/go/bin:${PATH}"
# Set working directory
WORKDIR /app
# Copy your Go application files
COPY ./example-backend/ .
# Build the project
RUN go build
# Test the project 
RUN go test ./...
#Expose default port 
EXPOSE 8080
# Run the project
CMD ["./server"]

