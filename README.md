# gh0st.0S
a operating system (with linux)
# gh0st.0S

A minimal, privacy-focused custom Linux operating system built from scratch using the Linux kernel and BusyBox.

## Features
* **Pure Linux Kernel:** Compiled directly from official sources (`v7.3.8`).
* **Lightweight Userland:** Powered by static **BusyBox** for a fast and minimal footprint.
* **Custom Identity & Icons:** Includes custom `os-release`, SVG branding, and the **Papirus-Dark** icon theme.
* **Bootable ISO:** Generates a ready-to-use GRUB bootable image (`gh0st0s.iso`).

## Prerequisites (Debian / Ubuntu)
Before running the build script on your host machine, install the required compilation and ISO generation tools:

```bash
sudo apt update
sudo apt install -y build-essential flex bison libssl-dev libelf-dev bc wget cpio grub-pc-bin grub-common xorriso
```

## Build Instructions
Clone the repository and run the build script to compile the kernel and generate the `.iso` file:

```bash
git clone https://github.com
cd gh0st.0S
chmod +x build.sh
./build.sh
```

Once finished, your bootable image will be available at `~/gh0st0s-build/gh0st0s.iso`.
