#From ubuntu:latest
FROM node:16-alpine
#RUN apt-get update
#RUN curl -sL https://deb.nodesource.com/setup_16.x | sudo -E bash -
#RUN curl -sL https://deb.nodesource.com/setup_16.x | bash
#RUN apt-get install -y nodejs
#RUN apt-get install -y npm
ENV REACT_APP_BACKEND_URL=http://172.18.153.216:8080/
WORKDIR /usr/src/app
COPY ./example-frontend/ ./
RUN npm install
RUN npm run build
RUN npm install -g serve
EXPOSE 5000
CMD ["serve", "-s", "-l", "5000", "build"]



