#include "global.h"
#include "packs.h"
#include "structs/PackOpening.h"
#include "structs/ShopState.h"

void F_080D4558(void);
void OpenPacks(s32 pack, u16 count);

/* opens the packs in the basket */
s32 OpenBasketPacks(void) {
    s32 pack;
    u32 middle = (24 + 144) / 2;

    FastClearMemory(&PackOpening, 0x1814);
    if (ShopState.slide_position < middle) {
        ShopState.slide_position = 24;
        ShopState.slide = 0;
    } else {
        ShopState.slide_position = 144;
        ShopState.slide = 2;
    }
    F_080D4558();
    for (pack = 0; pack < PACK_COUNT; pack++) {
        u16 count = ShopState.basket[pack];

        if (count != 0) OpenPacks(pack, count);
    }
    return 1;
}
