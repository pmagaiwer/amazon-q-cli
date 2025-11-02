#!/bin/bash
# Wrapper script para executar Amazon Q CLI facilmente
cd "$(dirname "$0")/../amazon-q-cli"
cargo run --bin chat_cli "$@"