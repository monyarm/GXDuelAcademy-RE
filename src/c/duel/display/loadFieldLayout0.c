#include "global.h"
#include "game/field.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/PointingHand.h"

extern const u8 ui_duel_field_zones_b[], sprites_field_card_back_b[], sprites_field_marker[],
    sprites_field_card_dark[], sprites_field_card_light[], sprites_field_hands[];
extern const void *const *const duel_field_designs[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* its mat, zones, cards and hands */
void LoadFieldLayout0(void) {
    const u16 *src;
    u16 *dst;
    s32 row, column;

    FastClearMemory(&PointingHandLayout0, sizeof(PointingHandLayout0));
    FastClearMemory((u8 *)&VRAM + 0x800, 0x1000);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x5A00, ui_duel_field_zones_b, 0x3D60);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4040, duel_field_designs[DuelFieldState.mat][DuelFieldState.layout],
                          0x13E0);
    DRAW_FIELD_MAP(dst, src, row, column, 20);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x680, sprites_field_card_back_b, 2, 2);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0xE80, sprites_field_marker, 2, 2);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x6C0, sprites_field_card_dark, 3, 4);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x720, sprites_field_card_light, 3, 4);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1800, sprites_field_hands, 8, 4, 16);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1900, sprites_field_hands + 0x6000, 2, 4, 16);
}
