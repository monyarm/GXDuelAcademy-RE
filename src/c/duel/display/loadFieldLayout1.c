#include "global.h"
#include "game/field.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/PointingHand.h"

extern const u8 ui_duel_field_zones_a[], sprites_field_card_back_a[], sprites_field_card_slot[],
    sprites_field_hands_a[];
extern const void *const *const duel_field_designs[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* its mat, zones, card backs and hands */
void LoadFieldLayout1(void) {
    const u16 *src;
    u16 *dst;
    s32 row, column;

    FastClearMemory(&PointingHandLayout1, sizeof(PointingHandLayout1));
    FastClearMemory((u8 *)&VRAM + 0x800, 0x1000);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x5A00, ui_duel_field_zones_a, 0xA20);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4040, duel_field_designs[DuelFieldState.mat][DuelFieldState.layout],
                          0xDE0);
    DRAW_FIELD_MAP(dst, src, row, column, 20);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x700, sprites_field_card_back_a, 2, 4);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x740, sprites_field_card_slot, 2, 4);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1C0, sprites_field_hands_a + 0x1000, 4, 4, 16);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1800, sprites_field_hands_a, 2, 4, 16);
    CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x1900, sprites_field_hands_a + 0x3800, 2, 2, 16);
}
