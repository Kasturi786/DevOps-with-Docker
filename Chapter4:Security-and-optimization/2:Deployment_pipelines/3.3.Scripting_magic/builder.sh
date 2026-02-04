#!/bin/bash

# Check if the correct number of arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <githubrepository> <dockerhubimagename>"
    exit 1
fi

# Assign arguments to variables
GITHUB_REPO=$1
DOCKER_IMAGE_NAME=$2

# Clone the GitHub repository
git clone https://github.com/$GITHUB_REPO repo

# Change directory to the cloned repository
cd repo

# Build the Docker image
docker buildx build -t $DOCKER_IMAGE_NAME .

# Push the Docker image to Docker Hub
docker push $DOCKER_IMAGE_NAME

# Clean up by removing the cloned repository
cd ..
rm -rf repo

echo "Docker image $DOCKER_IMAGE_NAME has been built and pushed to Docker Hub."
