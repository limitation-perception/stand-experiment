# multiarch-cpp-stand

Тренувальний проєкт: крос-компіляція C++ hello-world під armhf (32-біт) і arm64 (64-біт) з CMake + перевірка на Raspberry Pi через GitHub Actions self-hosted runner.

## Локальне тренування (без CI)

### 1. Встановити крос-компілятори

Arch Linux:
```bash
sudo pacman -S aarch64-linux-gnu-gcc cmake
paru -S arm-none-linux-gnueabihf-toolchain-bin   # готовий бінарний тулчейн, не компілюється з нуля
```
(AUR-пакет `arm-linux-gnueabihf-gcc` збирає весь GCC+glibc з нуля і часто падає на bootstrap-етапах —
для локального тренування використовуємо готовий бінарний тулчейн від ARM, звідси окремий
`toolchains/armhf-local.cmake` нижче, з іншим префіксом компілятора.)

Ubuntu/Debian:
```bash
sudo apt install gcc-aarch64-linux-gnu g++-aarch64-linux-gnu \
                  gcc-arm-linux-gnueabihf g++-arm-linux-gnueabihf cmake
```

### 2. Зібрати під arm64 (Release)
```bash
cmake -S . -B build-arm64 -DCMAKE_TOOLCHAIN_FILE=toolchains/arm64.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build-arm64
file build-arm64/hello
```

### 3. Зібрати під armhf (Debug)
```bash
cmake -S . -B build-armhf -DCMAKE_TOOLCHAIN_FILE=toolchains/armhf-local.cmake -DCMAKE_BUILD_TYPE=Debug
cmake --build build-armhf
file build-armhf/hello
```
(У CI на GitHub Actions далі використовується `toolchains/armhf.cmake` — там інша назва
компілятора, бо там працює Ubuntu/apt, а не Arch/AUR. Це нормально, обидва файли валідні,
кожен під своє середовище.)

### 4. Перевірити розрядність/архітектуру
```bash
file build-arm64/hello
file build-armhf/hello
readelf -h build-arm64/hello | grep -E "Class|Machine"
```

### 5. Стрипнути Release-бінарник
```bash
aarch64-linux-gnu-strip --strip-all build-arm64/hello
file build-arm64/hello   # має показати "not stripped" -> зникне після strip
```

## На Raspberry Pi

Скопіювати відповідний бінарник (arm64 для 64-бітної Raspberry Pi OS, armhf для 32-бітної) і запустити:
```bash
scp build-arm64/hello pi@<ip>:~/hello
ssh pi@<ip> './hello'
```
