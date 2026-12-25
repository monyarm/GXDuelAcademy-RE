#include "global.h"
#include "sheets.h"
#include "game/duel_tiles.h"
#include "game/field.h"
#include "game/gfx.h"
#include "game/hand_places.h"
#include "game/pointing_hand.h"
#include "structs/DuelFieldState.h"
#include "structs/FieldView.h"
#include "structs/SysState.h"

void SetFieldViewScroll(void);

/* only a part of it fits on the screen */
void LoadFieldLayout2(void) {
    s32 row, column;
    const u16 *src;
    u16 *dst;

    FastClearMemory(&FieldView, sizeof(FieldView));
    LOAD_FIELD_MAT(ui_duel_field_zones_c, 0x19C0);
    DRAW_FIELD_MAP(dst, src, row, column, 24);
    LOAD_SHEET(OBJ_TILE_ADDRESS(HAND_BACK_TILES_2), sprites_field_card_back_c);
    LOAD_SHEET(OBJ_TILE_ADDRESS(HAND_CARD_TILES_2), sprites_field_card_icon);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(POINTER_TILE), sprites_field_hands_c + 0x1000, 4, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(DUEL_TILE_LINK_MARK), sprites_field_hands_c, 2, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(DUEL_TILE_PLACE_ARROW), sprites_field_hands_c + 0x4000, 2, 2, 16);
    switch (DuelFieldState.cursor_row >> 1) {
        case 0:
            FieldView.scroll = 80;
            FieldView.view = FIELD_VIEW_LOWER;
            break;
        case 1:
            FieldView.scroll = 48;
            FieldView.view = FIELD_VIEW_MIDDLE;
            break;
        case 2:
            FieldView.scroll = 0;
            FieldView.view = FIELD_VIEW_UPPER;
            break;
    }
    SysState.vblank_callback = SetFieldViewScroll;
}
