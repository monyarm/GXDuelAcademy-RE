#include "global.h"
#include "game/gfx.h"

/* draws a picture of 128 x 128 pixels at (8, 16) */
void Draw128x128Picture(void) {
    s32 i;

    for (i = 0; i <= 3; i++)
        AddOamEntry((i % 2 * 64 + 8) | (i / 2 * 64 + 16) << 16, OBJ_64x64,
                    i % 2 * 8 + i / 2 * 256 + OBJ_TILE(0x10, 1, 3));
}
