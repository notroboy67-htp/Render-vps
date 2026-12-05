
FROM python:3.12-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV HOME=/root
ENV PORT=10000

RUN apt-get update && apt-get install -y \
    git curl wget nano vim unzip zip \
    sudo build-essential ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    jupyterlab \
    notebook \
    jupyter-server

WORKDIR /root

COPY jupyter_server_config.py /etc/jupyter/jupyter_server_config.py

EXPOSE 10000

CMD ["sh", "-c", "jupyter lab --allow-root --config=/etc/jupyter/jupyter_server_config.py --ip=0.0.0.0 --port=${PORT:-10000} --no-browser"]
