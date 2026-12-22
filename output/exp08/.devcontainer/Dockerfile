FROM spark:3.5.7-python3

USER root
RUN usermod -d /home/spark -s /bin/bash spark && mkdir -p /home/spark && chown spark:spark /home/spark
ENV HOME=/home/spark
USER spark
RUN python3 -m pip install --user --no-cache-dir --disable-pip-version-check \
    findspark==2.0.1 requests==2.32.5 ipykernel==6.30.1
