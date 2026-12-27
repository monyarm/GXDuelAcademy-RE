#include "global.h"
#include "structs/TextState.h"
#include "structs/CardListScreen.h"

extern const u16 *const bg_pda_maps[];

/* copies one of the PDA's maps, 30x20 cells, in palette 1 */
void CopyPdaMap(u16 screen) {
    u16 *dst = CardListScreen.bg_maps[0][0];
    const u16 *src = bg_pda_maps[screen];
    s32 x, y;

    for (y = 0; y < SCREEN_TILE_HEIGHT; y++) {
        for (x = 0; x < SCREEN_TILE_WIDTH; x++) *dst++ = *src++ + 0x1000;
        dst += BG_MAP_WIDTH - SCREEN_TILE_WIDTH;
    }
}
