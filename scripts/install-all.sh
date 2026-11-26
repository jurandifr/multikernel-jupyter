#!/bin/bash
set -e
DIR=$(cd "$(dirname "$0")" && pwd)
for f in 01-base.sh 02-python.sh 03-java.sh 04-kotlin.sh 05-rust.sh 06-node.sh 07-go.sh 08-sos.sh 09-validate.sh; do
  bash "$DIR/$f"
done
