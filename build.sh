#!/bin/sh
set -e

REPO="$PWD"
LOWDOWN_TAG=VERSION_1_4_0

if ! command -v lowdown >/dev/null 2>&1; then
  cd /tmp
  curl -sL "https://github.com/kristapsdz/lowdown/archive/refs/tags/$LOWDOWN_TAG.tar.gz" | tar xz
  cd "lowdown-$LOWDOWN_TAG"
  ./configure
  make
  export PATH="/tmp/lowdown-$LOWDOWN_TAG:$PATH"
  cd "$REPO"
fi

make
