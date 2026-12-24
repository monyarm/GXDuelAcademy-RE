#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u16 table_17EDD70[], table_17EDD8A[], D_097EDDB4[], D_097EDDBC[];
void AddFlippedOamEntry(u32 position, u32, u16 tile, u16 flip);

/* draws a speech bubble with a name (the tables: its width) beside a point, to its left past x = 128 */
void DrawNameBubble(u16 kind, u16 name, u32 position) {
    u16 x = position;
    u16 y = position >> 16;
    u16 left = x - 8;
    u16 flip = 0;
    u16 width;
    s32 i;

    switch (kind) {
        case 0:
            width = table_17EDD70[name];
            break;
        case 1:
            width = table_17EDD8A[name];
            break;
        case 2:
            width = D_097EDDB4[name];
            break;
        case 3:
            width = D_097EDDBC[name];
            break;
        default:
            return;
    }
    if (left > 120) {
        x -= 8;
        left = left - (width - 16);
        flip = 0x1000;
    }
    if (kind == 0) AddFlippedOamEntry(x | (y - 7) << 16, 0, 0x4432, flip);
    else AddFlippedOamEntry(x | (y + 13) << 16, 0, 0x4431, flip);
    for (i = 0; i < 3; i++) {
        AddOamEntry((left + i * 32) | y << 16, OBJ_32x16,
                    (u16)((i * 4 + (CardListScreen.button_copy) * 64 + 20) | 0x4400));
    }
}
