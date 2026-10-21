#include "global.h"

s32 F_080C672C(void) {
    FastClearMemory((u32)&VRAM + 4096, 128 << 3);
    F_080C6530();
    return 1;
}
