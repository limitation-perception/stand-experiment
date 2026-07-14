# multiarch-cpp-stand

Training project: C++ hello-world cross-compilation for armhf (32-bit) and arm64 (64-bit) with CMake + verification on Raspberry Pi via a GitHub Actions self-hosted runner.

## Local training (without CI)

### 1. Install cross-compilers

Arch Linux:
```bash
sudo pacman -S aarch64-linux-gnu-gcc cmake
paru -S arm-none-linux-gnueabihf-toolchain-bin   # prebuilt binary toolchain, not compiled from source
```
(The AUR package `arm-linux-gnueabihf-gcc` builds the whole GCC+glibc from source and often fails
at the bootstrap stages — for local training we use a prebuilt binary toolchain from ARM instead,
hence the separate `toolchains/armhf-local.cmake` below, with a different compiler prefix.)

Ubuntu/Debian:
```bash
sudo apt install gcc-aarch64-linux-gnu g++-aarch64-linux-gnu \
                  gcc-arm-linux-gnueabihf g++-arm-linux-gnueabihf cmake
```

### 2. Build for arm64 (Release)
```bash
cmake -S . -B build-arm64 -DCMAKE_TOOLCHAIN_FILE=toolchains/arm64.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build-arm64
file build-arm64/hello
```

### 3. Build for armhf (Debug)
```bash
cmake -S . -B build-armhf -DCMAKE_TOOLCHAIN_FILE=toolchains/armhf-local.cmake -DCMAKE_BUILD_TYPE=Debug
cmake --build build-armhf
file build-armhf/hello
```
(CI on GitHub Actions uses `toolchains/armhf.cmake` instead — the compiler there has a different
name, because it runs on Ubuntu/apt, not Arch/AUR. That's expected, both files are valid,
each for its own environment.)

### 4. Check bitness/architecture
```bash
file build-arm64/hello
file build-armhf/hello
readelf -h build-arm64/hello | grep -E "Class|Machine"
```

### 5. Strip the Release binary
```bash
aarch64-linux-gnu-strip --strip-all build-arm64/hello
file build-arm64/hello   # should show "not stripped" -> disappears after strip
```

## On the Raspberry Pi

Copy the matching binary (arm64 for 64-bit Raspberry Pi OS, armhf for 32-bit) and run it:
```bash
scp build-arm64/hello pi@<ip>:~/hello
ssh pi@<ip> './hello'
```
