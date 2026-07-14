# Toolchain-файл для крос-компіляції під 64-бітний ARM (Raspberry Pi OS 64-bit, aarch64)

set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)

# Важливо, коли в проєкті з'являться зовнішні бібліотеки (не потрібно для hello world):
# PROGRAM шукаємо на хості (наприклад, protoc), решту (бібліотеки/хедери) — лише в sysroot цілі.
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
