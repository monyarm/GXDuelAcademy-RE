#include "global.h"
#include "game/gfx.h"

void F_08081D3C(u32 a0) {
    s32 v0;
    v0 = 0;
    do {
        AddOamEntry(POSITION(v0 << 5, a0 + (248 << 1)), OBJ_32x16, (u16)((v0 << 2) + (128 << 2) | 224 << 7));
        AddOamEntry(POSITION(v0 << 5, a0 + (248 << 1)), OBJ_32x16, OBJ_TILE(0x1C0, 0, 10));
        v0 = v0 + 1;
    } while (v0 <= 7);
}
