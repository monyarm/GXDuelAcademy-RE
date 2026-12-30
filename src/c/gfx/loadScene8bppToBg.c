#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/scene.h"

/* nothing calls it */
u16 LoadScene8bppToBg(u16 *map, u16 bg, u16 place, u16 palette, u16 tile, const void *scene) {
    u16 char_base = (&REG_BG0CNT)[bg] & BGCNT_CHARBASE_MASK;
    SCENE_PARTS;
    u8 *dst = VRAM + (char_base << 12) + tile * 32;
    SCENE_CELLS(64);
    u16 i;

    LoadDataInWordChuncks(dst, tiles, *tile_count * 64);
    LoadDataInWordChuncks(BG_PALETTE(palette), (const u16 *)scene + 4, *color_count * 2);
    DRAW_SCENE_CELLS((void)0, tile / 2, 0)
    return *tile_count;
}
