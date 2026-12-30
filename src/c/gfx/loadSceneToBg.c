#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/scene.h"

#define IS_ALIGNED(address) (((u32)(address) & 7) == 0)

u32 LoadSceneToBg(void *map, u16 bg, u16 place, u16 palette, u16 tile, const void *scene) {
    u16 char_base = (&REG_BG0CNT)[bg] & BGCNT_CHARBASE_MASK;
    SCENE_PARTS;
    u8 *dst = VRAM + (char_base << 12) + tile * 32;
    SCENE_CELLS(32);
    u16 i, colors;

    if (!IS_ALIGNED(dst) || !IS_ALIGNED(tiles)) LoadDataInWordChuncks(dst, tiles, *tile_count * 32);
    else CopyWords64(dst, tiles, *tile_count * 32);
    LoadDataInWordChuncks(BG_PALETTE(palette), (const u16 *)scene + 4, *color_count * 2);
    DRAW_SCENE_CELLS(colors = (entry + MAP_TILE(0, palette)) & SCREEN_PALBANK_MASK, tile, colors)
    return *tile_count;
}
