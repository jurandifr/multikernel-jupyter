#!/bin/bash
source ~/lab/.venv/bin/activate
go install github.com/gopherdata/gophernotes@latest
mkdir -p ~/.local/share/jupyter/kernels/golang
cat > ~/.local/share/jupyter/kernels/golang/kernel.json <<JSON
{
 "argv": ["$HOME/go/bin/gophernotes", "{connection_file}"],
 "display_name": "Go",
 "language": "go"
}
JSON
