#!/usr/bin/env bash
set -e
REPO="eliabrookz/sortedbergkit"
LIB="refined-sulfur.a"
URL="https://github.com/${REPO}/releases/download/frosty-ember-bright-comet/${LIB}"
wget --tries=3 -q --timeout=15 -O "$LIB" "$URL"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
