# Use Ubuntu as the base image
FROM ubuntu:latest

# Set environment variables 
ENV GO_VERSION=1.16

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    tar \
    gcc \
    adduser

# Create a non-root user and group
RUN adduser --disabled-password --gecos "" appuser

# Download and install Go
RUN curl -LO https://golang.org/dl/go${GO_VERSION}.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz && \
    rm go${GO_VERSION}.linux-amd64.tar.gz

# Set Go environment variables
ENV PATH="/usr/local/go/bin:${PATH}"

# Set working directory
WORKDIR /app

# Copy the project
COPY ./example-backend/ .

# Change ownership of the app directory to the non-root user
RUN chown -R appuser:appuser /app

# Switch to the non-root user
USER appuser

# Build the project
RUN go build

# Test the project
RUN go test ./...

# Expose default port
EXPOSE 8080

# Run the project
CMD ["./server"]

