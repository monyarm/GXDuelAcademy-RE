#include "global.h"

extern u32 BaseMemoryAddr;

extern u16 BaseMemoryAddr__u16[] asm("BaseMemoryAddr");
void F_080E6AF4(void) {
    u16 *v0;
    u32 v1;
    v1 = 0;
    do {
        BaseMemoryAddr__u16[11652 + v1] = 0;
        v1 = v1 + 1;
    } while (v1 <= 11);
    F_080E6EF8();
    return;
}
