#!/bin/bash
cd ~/lab
python3.14 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install jupyterlab ipykernel tqdm duckdb pandas sqlalchemy duckdb-engine jupysql matplotlib
python -m ipykernel install --user --name python314 --display-name 'Python 3.14'
