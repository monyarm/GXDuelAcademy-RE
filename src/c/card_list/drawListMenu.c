#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void DrawListMenuCursor(void);

/* the open box: a row of pictures, drawn with sprites as wide as fit; the first entry can have a second half below */
void DrawListMenu(void) {
    s32 y = 64;
    s32 i; /* in tiles, 3 an entry */

    DrawListMenuCursor();
    for (i = 0; i < CardListScreen.menu_entry_count * 3;) {
        u16 left = CardListScreen.menu_entry_count * 3 - i;
        enum ObjShape shape;
        s32 width;
        u16 x;

        if (left < 2) {
            shape = OBJ_8x32;
            width = 1;
        } else if (left < 4) {
            shape = OBJ_16x32;
            width = 2;
        } else if (left < 8) {
            shape = OBJ_32x32;
            width = 4;
        } else {
            shape = OBJ_64x32;
            width = 8;
        }
        x = i * 8 + 24;
        AddOamEntry(SCREEN_POSITION(x, y + 4), shape, OBJ_TILE(LIST_TILE_BOX_PICTURES + i, 1, 3));
        if (i == 0 && CardListScreen.menu_entry == LIST_MENU_MOVE_CARD && CardListScreen.has_menu_halves) {
            AddOamEntry(POSITION(24, y + 28), OBJ_16x32, OBJ_TILE(LIST_TILE_LOWER_BOX_PICTURE, 1, 3));
            AddOamEntry(POSITION(40, y + 28), OBJ_8x32, OBJ_TILE(LIST_TILE_LOWER_BOX_PICTURE + 2, 1, 3));
            AddOamEntry(POSITION(16, y + 24), OBJ_32x32, OBJ_TILE(LIST_TILE_LOWER_BOX, 1, 4));
            AddOamEntry(POSITION(48, y + 24), OBJ_8x32, OBJ_TILE(LIST_TILE_LOWER_BOX + 4, 1, 4));
        }
        AddOamEntry(SCREEN_POSITION(x, y), shape, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
        i += width;
    }
    AddOamEntry(POSITION(16, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_LEFT, 1, 4));
    AddOamEntry(POSITION(CardListScreen.menu_entry_count * 24 + 24, y), OBJ_8x32,
                OBJ_TILE(LIST_TILE_BOX_RIGHT, 1, 4));
}
