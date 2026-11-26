FROM ubuntu:26.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y curl git unzip build-essential pkg-config libssl-dev libzmq3-dev openjdk-21-jdk maven python3.14 python3.14-venv python3-pip golang-go && rm -rf /var/lib/apt/lists/*
WORKDIR /workspace
RUN python3.14 -m venv /opt/venv
ENV PATH=/opt/venv/bin:$PATH
RUN pip install --upgrade pip && pip install jupyterlab ipykernel tqdm duckdb pandas sqlalchemy duckdb-engine jupysql matplotlib jjava kotlin-jupyter-kernel sos-notebook jupyterlab-sos gophernotes
RUN python -m ipykernel install --name python314 --display-name 'Python 3.14'
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y
ENV PATH=/root/.cargo/bin:$PATH
RUN rustup component add rust-src rustfmt clippy && cargo install --locked evcxr_jupyter && evcxr_jupyter --install
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash
SHELL ["/bin/bash", "-c"]
RUN source /root/.nvm/nvm.sh && nvm install 22 && nvm alias default 22 && npm install -g typescript tslab && tslab install
RUN mkdir -p /root/.local/share/jupyter/kernels/golang || true
CMD ["jupyter","lab","--ip=0.0.0.0","--allow-root","--no-browser"]
