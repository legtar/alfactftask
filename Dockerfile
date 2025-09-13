FROM ubuntu:24.04
ARG DEBIAN_FRONTEND="noninteractive"
RUN apt update && \
    apt -y install python3 python3-pip wget curl netcat-traditional

WORKDIR /app/

ADD src/requirements.txt ./requirements.txt

RUN pip3 install --break-system-packages -r /app/requirements.txt 

COPY src /app
WORKDIR /app

COPY how_to_block_ads.txt /how_to_block_ads.txt

ENTRYPOINT ["gunicorn", "-b", "0.0.0.0:8080", "-w", "4", "--log-level", "Info", "main:app"]
