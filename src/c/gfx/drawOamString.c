#include "global.h"
#include "game/gfx.h"

void DrawOamString(s32 arg0, s32 arg1, u8 *arg2) {
    while (*arg2 != 0) {
        s32 v = (arg1 << 16) | arg0;
        u8 c = *arg2++;
        AddOamEntry(v, OBJ_8x8, c);
        arg0 += 8;
    }
}
