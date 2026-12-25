#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u16 table_17EDD70[], table_17EDD8A[], D_097EDDB4[], D_097EDDBC[];
void AddFlippedOamEntry(u32 position, u32, u16 tile, u16 flip);

/* draws a speech bubble with a name (the tables: its width) beside a point, to its left past x = 128 */
void DrawNameBubble(u16 kind, u16 name, u32 position) {
    u16 x = position;
    u16 y = SCREEN_Y(position);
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
    if (kind == 0)
        AddFlippedOamEntry(POSITION(x, y - 7), OBJ_8x8, OBJ_TILE(LIST_TILE_BUBBLE_TIP_UP, 1, 4), flip);
    else AddFlippedOamEntry(POSITION(x, y + 13), OBJ_8x8, OBJ_TILE(LIST_TILE_BUBBLE_TIP_DOWN, 1, 4), flip);
    for (i = 0; i < 3; i++) {
        AddOamEntry(POSITION(left + i * 32, y), OBJ_32x16,
                    (u16)((i * 4 + (CardListScreen.button_copy) * 64 + 20) | 0x4400));
    }
}
