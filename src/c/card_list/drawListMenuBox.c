#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

/* the entries' pictures side by side, in a box; it opens from the left in frames 0 to 8 */
void DrawListMenuBox(u16 frame) {
    s32 width = frame * 3; /* of an entry */
    s32 x = (CardListScreen.menu_entry_count - 1) * width + 24;
    s32 y = 64;
    s32 i;

    AddOamEntry(POSITION(x + 24, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_RIGHT, 1, 4));
    for (i = CardListScreen.menu_entry_count - 1; i >= 0; i--) {
        AddOamEntry(POSITION(x, y + 4), OBJ_16x32, OBJ_TILE(LIST_TILE_BOX_PICTURES + i * 3, 1, 3));
        AddOamEntry(POSITION(x + 16, y + 4), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_PICTURES + i * 3 + 2, 1, 3));
        AddOamEntry(POSITION(x, y), OBJ_16x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
        AddOamEntry(POSITION(x + 16, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
        x -= width;
    }
    AddOamEntry(POSITION(16, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_LEFT, 1, 4));
}
