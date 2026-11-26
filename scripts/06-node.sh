#!/bin/bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash
source ~/.bashrc
nvm install 22
nvm alias default 22
npm install -g typescript tslab
tslab install --python="$(which python)"
