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
    FastClearMemory((u8 *)&VRAM + 0x800, 0x1000);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x5A00, ui_duel_field_zones_c, 0x10C0);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4040, duel_field_designs[DuelFieldState.mat][DuelFieldState.layout],
                          0x19C0);
    DRAW_FIELD_MAP(dst, src, row, column, 24);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x680, sprites_field_card_back_c, 4, 4);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x700, sprites_field_card_icon, 4, 4);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1C0, sprites_field_hands_c + 0x1000, 4, 4, 16);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1800, sprites_field_hands_c, 2, 4, 16);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1900, sprites_field_hands_c + 0x4000, 2, 2, 16);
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
