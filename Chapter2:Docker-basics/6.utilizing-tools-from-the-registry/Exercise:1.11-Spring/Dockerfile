FROM amazoncorretto:24.0.1-alpine3.21
WORKDIR /usr/src/app
COPY ./spring-example-project .
RUN ./mvnw package
EXPOSE 8080
CMD ["java", "-jar", "./target/docker-example-1.1.3.jar"]

