export CC=gcc
export march="armv8-a"
export cpus="cortex-a53"
export flags="crypto+aes+sha2+crc+simd"
export CCFLAGS="-O3 -mcpu=cortex-a53+crypto -mtune=cortex-a53 -mabi=lp64 -DUSE_ASM -flax-vector-conversions -fno-strict-aliasing -fno-stack-protector -mno-strict-align -fomit-frame-pointer"
export FLAGS_DBG="-Og -march=armv8-a -flax-vector-conversions"
export FLAGS="$CCFLAGS"
