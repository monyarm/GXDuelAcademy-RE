#include "global.h"
#include "sheets.h"
#include "game/field.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/PointingHand.h"

/* its mat, zones, card backs and hands */
void LoadFieldLayout1(void) {
    const u16 *src;
    u16 *dst;
    s32 row, column;

    FastClearMemory(&PointingHandLayout1, sizeof(PointingHandLayout1));
    LOAD_FIELD_MAT(ui_duel_field_zones_a, 0xDE0);
    DRAW_FIELD_MAP(dst, src, row, column, 20);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x38), sprites_field_card_back_a);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x3A), sprites_field_card_slot);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xE), sprites_field_hands_a + 0x1000, 4, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC0), sprites_field_hands_a, 2, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC8), sprites_field_hands_a + 0x3800, 2, 2, 16);
}
