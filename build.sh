#!/bin/bash
echo "install gh0st.0s with the linux kernel"

mkdir -p ~/gh0st0s-build
cd ~/gh0st0s-build

wget https://kernel.org

tar -xvf linux-7.3.8.tar.xz
cd linux-7.3.8

make defconfig
make -j$(nproc)

echo "the kernel is compiled with success!"