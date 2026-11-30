FROM ubuntu:20.04

RUN apt-get update && apt-get install -qy python

COPY entrypoint.sh /entrypoint.sh
COPY extractReport.py /usr/bin/extractReport.py

ENTRYPOINT ["/entrypoint.sh"]
