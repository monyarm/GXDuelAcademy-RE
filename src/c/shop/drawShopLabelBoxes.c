#include "global.h"
#include "structs/ShopState.h"

void DrawShopLabelBox(u16 cell, u16 width);

void DrawShopLabelBoxes(void) {
    DrawShopLabelBox(2 * 32 + 19, 11);
    DrawShopLabelBox(4 * 32 + 23, 7);
    DrawShopLabelBox(8 * 32 + 8, ShopState.pack_names_width);
    DrawShopLabelBox(10 * 32 + 8, 18);
    DrawShopLabelBox(12 * 32 + 8, 8);
}
