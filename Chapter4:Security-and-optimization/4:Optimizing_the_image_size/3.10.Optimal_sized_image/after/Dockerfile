FROM amazoncorretto:24.0.1-alpine3.21 AS builder

WORKDIR /app

COPY ./spring-example-project .

RUN ./mvnw package -DskipTests

FROM amazoncorretto:24.0.1-alpine3.21

WORKDIR /home/appuser

COPY --from=builder /app/target/docker-example-1.1.3.jar ./app.jar

RUN addgroup -S appgroup && \
         adduser -S appuser -G appgroup && \
         chown -R appuser:appgroup /home/appuser

USER appuser

EXPOSE 8080

CMD ["java", "-jar", "app.jar"]
