FROM ubuntu:24.04
WORKDIR /image_for_script
RUN apt-get update && apt-get install curl -y
COPY ./script.sh .
RUN chmod +x script.sh
ENTRYPOINT ["./script.sh"]


