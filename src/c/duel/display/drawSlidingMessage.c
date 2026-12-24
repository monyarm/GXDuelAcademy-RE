#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

/* draws the text that slides in from the right along the screen's bottom, in 32x16 pieces, 8 to a row of tiles */
void DrawSlidingMessage(u16 x) {
    u16 piece = 0;
    u16 tile = 0x140;
    s32 count, i;

    if (x > 240) {
        s32 past = x - 240;
        s32 gone = past / 32;

        piece = gone;
        count = DuelFieldState.scratch - piece;
        if (piece / 8 != 0) {
            tile += piece / 8 * 64;
            piece &= 7;
        }
        x = past - gone * 32 + 240;
    } else count = x / 32 + 1;
    if (count > 9) count = 9;
    for (i = 0; i < count; i++) {
        AddOamEntry((0x2F0 - x + i * 32) | 0x910000, OBJ_32x16, tile + piece * 4);
        piece++;
        if (piece > 7) {
            piece = 0;
            tile += 64;
        }
    }
}
