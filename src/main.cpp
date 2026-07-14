#include <iostream>

int main() {
    std::cout << "Hello from multiarch stand!\n";

#if defined(__aarch64__)
    std::cout << "Architecture: arm64 (aarch64)\n";
#elif defined(__arm__)
    std::cout << "Architecture: armhf (32-bit ARM)\n";
#elif defined(__x86_64__)
    std::cout << "Architecture: x86_64\n";
#else
    std::cout << "Architecture: unknown\n";
#endif

#ifdef NDEBUG
    std::cout << "Build type: Release (NDEBUG defined)\n";
#else
    std::cout << "Build type: Debug\n";
#endif

    return 0;
}
