#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

TYPOS_VERSION=v1.53.0

case "$(uname -m)" in
    arm64|aarch64) ARCH=aarch64 ;;
    *) ARCH=x86_64 ;;
esac

if [[ $OSTYPE == darwin* ]] ; then
    TARGET="${ARCH}-apple-darwin"
else
    TARGET="${ARCH}-unknown-linux-musl"
fi

curl --disable --fail --silent --show-error --location "https://github.com/crate-ci/typos/releases/download/${TYPOS_VERSION}/typos-${TYPOS_VERSION}-${TARGET}.tar.gz" | tar xzf - ./typos
./typos && echo "No typos found."
