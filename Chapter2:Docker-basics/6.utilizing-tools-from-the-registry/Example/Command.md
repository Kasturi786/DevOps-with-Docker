
Docker command to build and run the rail-project

docker buildx build . -t rails-project && docker run -p 3000:3000 rails-project
