#!/bin/bash
echo "install gh0st.0s with the linux kernel"

mkdir -p ~/gh0st0s-build
cd ~/gh0st0s-build

wget https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.8.tar.xz

tar -xvf linux-7.3.8.tar.xz
cd linux-7.3.8

make defconfig
make -j$(nproc)

echo "the kernel is compiled with success!"

cd ~/gh0st0s-build

wget https://busybox.net/downloads/busybox-1.36.1.tar.bz2

tar -xjf busybox-1.36.1.tar.bz2

cd busybox-1.36.1

make defconfig

sed -i 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' .config

make -j"$(nproc)"

make CONFIG_PREFIX="$PWD/_install" install