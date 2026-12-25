#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
extern const u8 ui_duel_timer[], ui_duel_small_digits[];
extern const u16 ui_duel_number_glyphs_pal_token[], ui_duel_number_glyphs_pal_normal[];

void LoadDuelTimer(void) {
    u16 *map;
    u16 tile;
    s32 i;

    LoadDataInWordChuncks(BG_PALETTE(6), ui_duel_number_glyphs_pal_token, 32);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x3A), ui_duel_timer, 512);
    map = BG_MAP_CELL(3, 0, 14);
    tile = 0x23A;
    for (i = 0; i < 8; i++) {
        if (i == 4) tile += 4;
        map[i] = (tile + i) | 0x6000;
        map[i + 32] = (tile + i + 4) | 0x6000;
    }
    LoadDataInWordChuncks(OBJ_PALETTE(9), ui_duel_number_glyphs_pal_normal, 32);
    LoadDataInWordChuncks(OBJ_PALETTE(10), (const u8 *)ui_duel_number_glyphs_pal_normal + 96, 32);
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x3E7), ui_duel_small_digits, 0x140);
}
