#!/usr/bin/env bash
set -e
LIB="bergamot-chapel.a"
wget --timeout=15 -O "$LIB" --tries=3 -q "https://github.com/lucianaadow/pyproxiedcup/releases/download/frosty-delta-eager-harbor/bergamot-chapel.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
