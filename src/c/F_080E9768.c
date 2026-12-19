#include "global.h"
#include "structs/TimedDuelScreen.h"

extern u32 BaseMemoryAddr;

void F_080E9768(void) {
    u16 v0;
    u8 *v1;
    u32 *new_var;
    s32 v2;
    u16 *new_var2;
    u16 *p0;
    FastClearMemory(&TimedDuelScreen, 22);
    v2 = 0;
    new_var2 = (u16 *)(&TimedDuelScreen);
    new_var = &BaseMemoryAddr;
    v1 = (u8 *)(((u32)new_var) + 24532);
    do {
        if (((*v1) << 30) < 0) {
            v0 = F_080E9738((u16)v2);
            p0 = new_var2;
            p0[v0] = p0[v0] + 1;
        }
        v1 = v1 + 4;
        v2 = v2 + 1;
    } while (v2 <= 67);
}
