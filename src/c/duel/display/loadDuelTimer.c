#include "global.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "game/gfx.h"
extern const u16 ui_duel_number_glyphs_pal_token[], ui_duel_number_glyphs_pal_normal[];

void LoadDuelTimer(void) {
    u16 *map;
    u16 tile;
    s32 i;

    LOAD_PALETTES(BG_PALETTE(6), ui_duel_number_glyphs_pal_token, 1);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x3A), ui_duel_timer, 512);
    map = BG_MAP_CELL(3, 0, 14);
    tile = 0x23A;
    for (i = 0; i < 8; i++) {
        if (i == 4) tile += 4;
        map[i] = MAP_TILE(tile + i, 6);
        map[i + 32] = MAP_TILE(tile + i + 4, 6);
    }
    LOAD_PALETTES(OBJ_PALETTE(9), ui_duel_number_glyphs_pal_normal, 1);
    LoadDataInWordChuncks(OBJ_PALETTE(10), (const u8 *)ui_duel_number_glyphs_pal_normal + 96, 32);
    LOAD_TILES(OBJ_TILE_ADDRESS(0x3E7), ui_duel_small_digits);
}
