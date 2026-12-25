#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

/* draws the 20 medals of a page of timed duels, their rows sliding out to the right one after the other */
void DrawTimedDuelMedals(u16 page, u16 frame) {
    s32 row, i;

    for (row = 0; row < 5; row++) {
        u16 left = 8;
        s32 start = (5 - row) * 8;

        if (frame > start) left = (frame - start) * 12 + 8;
        for (i = 0; i < 4; i++) {
            u16 number = page * 20 + row * 4 + i;
            u32 picture = 0;
            u16 x = left + i * 56;

            if (x >= 240) break;
            if (!SaveData.timed_duels[number].open) picture = 2;
            else if (SaveData.timed_duels[number].won) picture = IS_JAPANESE_ROM() ? 1 : 3;
            AddOamEntry(POSITION(x, (row * 3 + 5) * 8), OBJ_64x32,
                        (u16)((s16)((picture & 1) * 8 + (picture >> 1) * 128 + 1) | (s16)0x8800));
        }
    }
}
