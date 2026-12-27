#include "global.h"
#include "game/gfx.h"

void DrawOamString(s32 x, s32 y, u8 *text) {
    while (*text != 0) {
        s32 v = (y << 16) | x;
        u8 c = *text++;
        AddOamEntry(v, OBJ_8x8, c);
        x += 8;
    }
}
