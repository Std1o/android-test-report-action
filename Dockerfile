FROM ubuntu:20.04

RUN apt-get update && apt-get install -y ca-certificates && \
    sed -i 's|http://archive.ubuntu.com|https://archive.ubuntu.com|g' /etc/apt/sources.list && \
    sed -i 's|http://security.ubuntu.com|https://security.ubuntu.com|g' /etc/apt/sources.list && \
    apt-get update && apt-get install -qy python

COPY entrypoint.sh /entrypoint.sh
COPY extractReport.py /usr/bin/extractReport.py

ENTRYPOINT ["/entrypoint.sh"]
