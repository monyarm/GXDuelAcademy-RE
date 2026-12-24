#include "global.h"
#include "game/gfx.h"

extern const u16 password_error_tiles[];

void DrawPasswordError(void) {
    s32 i;

    for (i = 0; i <= 6; i++)
        AddOamEntry(SCREEN_POSITION(i * 12 + 128, 71), OBJ_16x16,
                    OBJ_TILE(password_error_tiles[i] + 128, 1, 4));
}
