#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

u16 GetPuzzleId(u16 level, u16 number);

/* draws the plates of a level's puzzles, 4 in a row; at the start the rows slide in from the right */
void DrawPuzzlePlates(u16 level, u16 count, u16 frame) {
    s32 row, column;

    for (row = 0; row < 3; row++) {
        u16 left = 8;

        if (frame > (5 - row) * 8) left = (frame - (5 - row) * 8) * 12 + 8;
        for (column = 0; column < 4; column++) {
            u16 number = row * 4 + column;
            u16 id = GetPuzzleId(level, number);
            u16 plate = 0;
            u16 x = left + column * 56;

            if (number >= count) return;
            if (x > 239) break;
            if (SaveData.puzzles[id].won) plate = 3;
            AddOamEntry(x | (row * 24 + 48) << 16, OBJ_64x32,
                        ((plate & 1) * 8 + (plate >> 1) * 128 + 1) | 0x8800);
        }
    }
}
