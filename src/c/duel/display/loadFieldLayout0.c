#include "global.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/field.h"
#include "game/gfx.h"
#include "game/hand_places.h"
#include "structs/DuelFieldState.h"
#include "structs/PointingHand.h"

/* its mat, zones, cards and hands */
void LoadFieldLayout0(void) {
    const u16 *src;
    u16 *dst;
    s32 row, column;

    FastClearMemory(&PointingHandLayout0, sizeof(PointingHandLayout0));
    LOAD_FIELD_MAT(ui_duel_field_zones_b, 0x13E0);
    DRAW_FIELD_MAP(dst, src, row, column, 20);
    LOAD_SHEET(OBJ_TILE_ADDRESS(HAND_BACK_TILES_0), sprites_field_card_back_b);
    LOAD_SHEET(OBJ_TILE_ADDRESS(OPPONENT_HAND_CARD_TILES_0), sprites_field_marker);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x36), sprites_field_card_dark);
    LOAD_SHEET(OBJ_TILE_ADDRESS(HAND_CARD_TILES_0), sprites_field_card_light);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(DUEL_TILE_LINK_MARK), sprites_field_hands, 8, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(DUEL_TILE_PLACE_ARROW), sprites_field_hands + 0x6000, 2, 4, 16);
}
