FROM node:16-alpine

# Create app directory
WORKDIR /usr/src/app

# Create a non-root user and group
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Copy application files
COPY ./example-frontend/ ./

# Install dependencies and build the app
RUN npm install && npm run build

# Install serve globally
RUN npm install -g serve

# Change ownership of the app directory to the non-root user
RUN chown -R appuser:appgroup /usr/src/app

# Switch to the non-root user
USER appuser

# Expose the port the app runs on
EXPOSE 5000

# Command to run the app
CMD ["serve", "-s", "-l", "5000", "build"]

