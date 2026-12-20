#include <windows.h>
#include <stdio.h>

#if _MSC_VER != 1200 || !defined(_M_IX86)
#error Expected the Visual C++ 6.0 x86 compiler
#endif

int main() {
    if (sizeof(void*) != 4 || !GetCurrentProcessId()) return 1;
    try {
        throw 6;
    } catch (int version) {
        printf("VC%d x86 runtime OK\n", version);
        return version == 6 ? 0 : 1;
    }
}
