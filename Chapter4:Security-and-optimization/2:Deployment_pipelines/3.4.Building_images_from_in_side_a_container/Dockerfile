FROM docker:latest

# Install git and bash
RUN apk add --no-cache git bash

# Copy the builder script
COPY builder.sh /builder.sh
RUN chmod +x /builder.sh

# Set the entrypoint
ENTRYPOINT ["/builder.sh"]

