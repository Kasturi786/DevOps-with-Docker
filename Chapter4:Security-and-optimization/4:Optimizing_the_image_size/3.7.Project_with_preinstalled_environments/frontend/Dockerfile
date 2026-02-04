FROM node:16-alpine AS builder

WORKDIR /app

COPY ./example-frontend/ ./

RUN npm install && \
    npm run build

FROM node:16-alpine

RUN npm install -g serve && \
        addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /home/appuser/app
COPY --from=builder /app/build ./build

RUN chown -R appuser:appgroup /home/appuser/app

USER appuser

EXPOSE 5000

CMD ["serve", "-s", "build", "-l", "5000"]

