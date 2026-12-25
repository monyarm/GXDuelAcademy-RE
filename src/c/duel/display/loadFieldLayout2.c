#include "global.h"
#include "game/field.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/FieldView.h"
#include "structs/SysState.h"

extern const u8 ui_duel_field_zones_c[], sprites_field_card_back_c[], sprites_field_card_icon[],
    sprites_field_hands_c[];
extern const void *const *const duel_field_designs[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);
void SetFieldViewScroll(void);

/* only a part of it fits on the screen */
void LoadFieldLayout2(void) {
    s32 row, column;
    const u16 *src;
    u16 *dst;

    FastClearMemory(&FieldView, sizeof(FieldView));
    FastClearMemory(BG_MAP(1), 0x1000);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xD0), ui_duel_field_zones_c, 0x10C0);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2),
                          duel_field_designs[DuelFieldState.mat][DuelFieldState.layout], 0x19C0);
    DRAW_FIELD_MAP(dst, src, row, column, 24);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x34), sprites_field_card_back_c, 4, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x38), sprites_field_card_icon, 4, 4);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xE), sprites_field_hands_c + 0x1000, 4, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC0), sprites_field_hands_c, 2, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC8), sprites_field_hands_c + 0x4000, 2, 2, 16);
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
