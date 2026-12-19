#include "global.h"

void F_08081D3C(u32 a0) {
    s32 v0;
    v0 = 0;
    do {
        AddOamEntry(v0 << 5 | a0 + (248 << 1) << 16, 129 << 7, (u16)((v0 << 2) + (128 << 2) | 224 << 7));
        AddOamEntry(v0 << 5 | a0 + (248 << 1) << 16, 129 << 7, 41408);
        v0 = v0 + 1;
    } while (v0 <= 7);
}
