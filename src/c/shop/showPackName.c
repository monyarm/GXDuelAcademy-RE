#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

const void *GetPackName(u32 pack);

void ShowPackName(u16 pack) {
    u16 *map;
    u16 tile;
    s32 row, column;
    const void *name = GetPackName(pack);
    s32 y = IS_JAPANESE_ROM() ? 2 : 3;

    TextState.large = 1;
    InitTextCanvas(20, 2);
    DrawText(8, y, TEXT_OUTLINE | 8, name);
    DrawText(8, y, 7, name);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0xBC), 0);
    map = BG_MAP_CELL(3, 8, 8);
    tile = 188;
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 19; column++) *map++ = tile++;
        map += 12;
    }
}
