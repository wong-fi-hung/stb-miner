#!/bin/bash
set -e

make distclean || true
rm -f config.status
./autogen.sh || true

# ARMv8-A / Cortex-A53 tuned build. +crypto enables ARM AES/SHA instructions;
# code dispatch still retains its non-crypto/NEON fallback path.
CFLAGS="${CFLAGS:--O3 -mcpu=cortex-a53+crypto -mtune=cortex-a53 -flax-vector-conversions -fno-strict-aliasing -fno-omit-frame-pointer}"
export CFLAGS

./configure --with-curl
make -j "$(nproc)"
strip -s cpuminer
