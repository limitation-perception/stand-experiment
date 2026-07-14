# Toolchain-файл ЛИШЕ для локального тренування на Arch Linux.
# Використовує готовий бінарний тулчейн від ARM (пакет AUR arm-none-linux-gnueabihf-toolchain-bin),
# бо AUR-версія з назвою arm-linux-gnueabihf-gcc компілюється з нуля і часто падає на bootstrap-етапах.
#
# У GitHub Actions (Ubuntu) використовується toolchains/armhf.cmake — там пакет apt
# називає компілятор інакше (arm-linux-gnueabihf-gcc), тому той файл не чіпаємо.

set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(CMAKE_C_COMPILER   arm-none-linux-gnueabihf-gcc)
set(CMAKE_CXX_COMPILER arm-none-linux-gnueabihf-g++)

set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
