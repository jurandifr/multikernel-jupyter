#!/bin/bash
curl https://sh.rustup.rs -sSf | sh -s -- -y
source "$HOME/.cargo/env"
rustup component add rust-src rustfmt clippy
cargo install --locked evcxr_jupyter
evcxr_jupyter --install
