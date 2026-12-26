#include "global.h"
#include "structs/ShopState.h"

void ClearShopTextRow(u32 at, u32 width);

void ClearPackTexts(void) {
    u16 *map = BG_MAP_CELL(3, 8, 8);
    s32 row, col;

    for (row = 0; row < 2; row++) {
        for (col = 0; col < 20; col++) *map++ = 186;
        map += 32 - 20;
    }
    ClearShopTextRow(83, 11);
    ClearShopTextRow(151, 7);
    ClearShopTextRow(264, ShopState.pack_names_width);
    ClearShopTextRow(328, 18);
    ClearShopTextRow(392, 8);
}
