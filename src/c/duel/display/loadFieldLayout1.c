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
    FastClearMemory(BG_MAP(1), 0x1000);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xD0), ui_duel_field_zones_a, 0xA20);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2),
                          duel_field_designs[DuelFieldState.mat][DuelFieldState.layout], 0xDE0);
    DRAW_FIELD_MAP(dst, src, row, column, 20);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x38), sprites_field_card_back_a, 2, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x3A), sprites_field_card_slot, 2, 4);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xE), sprites_field_hands_a + 0x1000, 4, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC0), sprites_field_hands_a, 2, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC8), sprites_field_hands_a + 0x3800, 2, 2, 16);
}
