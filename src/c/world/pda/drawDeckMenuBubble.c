#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u16 deck_menu_bubble_widths[];
void AddFlippedOamEntry(u32 position, u32 shape, u16 tile, u16 flip);

/* the name of a button of the deck menu, like DrawNameBubble */
void DrawDeckMenuBubble(u16 entry, u32 position) {
    u16 x = position;
    u16 y = HIGH_HALF(position);
    u16 left = x - 8;
    u16 flip = 0;
    u16 width = deck_menu_bubble_widths[entry];
    s32 i;

    if (left > 120) {
        x -= 8;
        left = left - (width - 16);
        flip = OBJ_ATTR1_HFLIP;
    }
    AddFlippedOamEntry(POSITION(x, y + 13), OBJ_8x8, OBJ_TILE(LIST_TILE_BUBBLE_TIP_DOWN, 1, 4), flip);
    for (i = 0; i < 3; i++) {
        AddOamEntry(POSITION(left + i * 32, y), OBJ_32x16,
                    (u16)((i * 4 + CardListScreen.button_copy * 64 + 20) | 0x4400));
    }
}
