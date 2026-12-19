#include "global.h"

extern u32 BaseMemoryAddr;

extern u8 BaseMemoryAddr__u8[] asm("BaseMemoryAddr");

s32 F_080E6BEC(void) {
    u8 *v0;
    s32 v1;
    int new_var;
    int new_var2;
    u32 v2;
    new_var2 = 23332;
    v1 = 0;
    v2 = 1;
    v0 = &BaseMemoryAddr__u8[new_var2];
    do {
        new_var = 4;
        if (((*v0) << 31) != 0) {
            v1 = v1 + 1;
        }
        v0 = v0 + new_var;
        v2 = v2 + 1;
    } while (v2 <= 199);
    return v1;
}
