#include "global.h"
#include "game/gfx.h"

extern const u8 ui_duel_small_icons[];
extern const u16 ui_duel_number_glyphs_pal_token[];

/* the tiles of a frame in OBJ VRAM: corner, edges and middle */
void DrawObjFrame(void) {
    const u8 *tiles = ui_duel_small_icons + 128;
    s32 i, j;

    LoadDataInWordChuncks(OBJ_PALETTE(5), ui_duel_number_glyphs_pal_token, 32);
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x13A), tiles, 128);
    tiles += 128;
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x130), tiles, 32);
    for (i = 1; i <= 8; i++) LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x130 + (u16)i), tiles + 32, 32);
    for (i = 1; i <= 8; i++) LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x130 + ((u16)i) * 32), tiles + 128, 32);
    for (i = 1; i <= 8; i++) {
        for (j = 1; j <= 7; j++)
            LoadDataInWordChuncks(OBJ_TILE_ADDRESS((u16)i + (u16)j * 32 + 0x130), tiles + 160, 32);
    }
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x230), tiles + 256, 32);
    for (i = 1; i <= 8; i++) LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x230 + (u16)i), tiles + 288, 32);
}
