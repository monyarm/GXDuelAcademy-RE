#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"

extern const u8 ui_duel_small_icons[];
extern const u16 ui_duel_number_glyphs_pal_token[];

/* the tiles of a frame in OBJ VRAM: corner, edges and middle */
void F_080BA36C(void) {
    const u8 *tiles = ui_duel_small_icons + 128;
    s32 i, j;

    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0xA0, ui_duel_number_glyphs_pal_token, 32);
    LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x2740, tiles, 128);
    tiles += 128;
    LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x2600, tiles, 32);
    for (i = 1; i <= 8; i++) LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x2600 + (u16)i * 32, tiles + 32, 32);
    for (i = 1; i <= 8; i++) LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x2600 + (u16)i * 1024, tiles + 128, 32);
    for (i = 1; i <= 8; i++) {
        for (j = 1; j <= 7; j++)
            LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x2600 + ((u16)i + (u16)j * 32) * 32, tiles + 160, 32);
    }
    LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x4600, tiles + 256, 32);
    for (i = 1; i <= 8; i++) LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x4600 + (u16)i * 32, tiles + 288, 32);
}
