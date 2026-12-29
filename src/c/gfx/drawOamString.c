#include "global.h"
#include "game/gfx.h"

void DrawOamString(s32 x, s32 y, u8 *text) {
    while (*text != 0) {
        s32 position = SCREEN_POSITION(x, y);
        u8 tile = *text++;
        AddOamEntry(position, OBJ_8x8, tile);
        x += 8;
    }
}
