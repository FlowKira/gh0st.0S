
#!/bin/bash

echo "Installing gh0st.0s..."

BUILD="$HOME/gh0st0s-build"
ROOTFS="$BUILD/rootfs"
ISO="$BUILD/iso"

mkdir -p "$BUILD"
cd "$BUILD"

# Linux kernel

wget -c https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.121.tar.xz

tar -xf linux-6.12.121.tar.xz

cd linux-6.12.121

make defconfig
make -j"$(nproc)"

cd "$BUILD"

# BusyBox

wget -c https://busybox.net/downloads/busybox-1.36.1.tar.bz2
tar -xjf busybox-1.36.1.tar.bz2

cd busybox-1.36.1

make defconfig

sed -i 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' .config

make -j"$(nproc)"
make CONFIG_PREFIX="$ROOTFS" install

cd "$BUILD"

# Root filesystem

mkdir -p "$ROOTFS"/{dev,proc,sys,run,tmp,etc}
mkdir -p "$ROOTFS/usr/share/pixmaps"
mkdir -p "$ROOTFS/usr/share/icons"

cp "$HOME/gh0st.0S/logo/gh0st0s.svg" \
"$ROOTFS/usr/share/pixmaps/gh0st0s.svg"

# Papirus theme

wget -c https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/archive/refs/heads/master.tar.gz -O papirus.tar.gz

tar -xzf papirus.tar.gz

cp -r papirus-icon-theme-master/Papirus-Dark \
"$ROOTFS/usr/share/icons/"

# Init

cat > "$ROOTFS/init" <<'EOF'
#!/bin/sh

mount -t proc proc /proc
mount -t sysfs sysfs /sys
mount -t devtmpfs devtmpfs /dev

echo "Welcome to gh0st.0s"

exec /bin/sh
EOF

chmod +x "$ROOTFS/init"

# Initramfs

mkdir -p "$ISO/boot/grub"

cd "$ROOTFS"

find . -print0 | cpio --null -o --format=newc | gzip -9 > "$ISO/boot/initramfs.gz"

# Kernel

cp "$BUILD/linux-6.12.121/arch/x86/boot/bzImage" \
"$ISO/boot/vmlinuz"
# GRUB

cat > "$ISO/boot/grub/grub.cfg" <<'EOF'
set timeout=5
set default=0

menuentry "gh0st.0s Linux" {
    linux /boot/vmlinuz console=tty0
    initrd /boot/initramfs.gz
}
EOF

# Build ISO

cd "$BUILD"

grub-mkrescue -o gh0st0s.iso "$ISO"

echo "gh0st.0s ISO created successfully!"
