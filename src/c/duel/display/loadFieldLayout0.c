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
    FastClearMemory(BG_MAP(1), 0x1000);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0xD0), ui_duel_field_zones_b, 0x3D60);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2),
                          duel_field_designs[DuelFieldState.mat][DuelFieldState.layout], 0x13E0);
    DRAW_FIELD_MAP(dst, src, row, column, 20);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x34), sprites_field_card_back_b, 2, 2);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x74), sprites_field_marker, 2, 2);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x36), sprites_field_card_dark, 3, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x39), sprites_field_card_light, 3, 4);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC0), sprites_field_hands, 8, 4, 16);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0xC8), sprites_field_hands + 0x6000, 2, 4, 16);
}
