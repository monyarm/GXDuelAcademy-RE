#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
extern const u8 ui_duel_timer[], ui_duel_small_digits[];
extern const u16 ui_duel_number_glyphs_pal_token[], ui_duel_number_glyphs_pal_normal[];

/* loads the duel's timer and the digits for it */
void F_08002468(void) {
    u16 *map;
    u16 tile;
    s32 i;

    LoadDataInWordChuncks((u8 *)&PLTT + 0xC0, ui_duel_number_glyphs_pal_token, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x8740, ui_duel_timer, 512);
    map = (u16 *)((u8 *)&VRAM + 0x1B80);
    tile = 0x23A;
    for (i = 0; i < 8; i++) {
        if (i == 4) tile += 4;
        map[i] = (tile + i) | 0x6000;
        map[i + 32] = (tile + i + 4) | 0x6000;
    }
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x120, ui_duel_number_glyphs_pal_normal, 32);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, (const u8 *)ui_duel_number_glyphs_pal_normal + 96, 32);
    LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x7CE0, ui_duel_small_digits, 0x140);
}
