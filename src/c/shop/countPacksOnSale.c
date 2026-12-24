#include "global.h"
#include "packs.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

u16 CountPacksOnSale(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i < PACK_COUNT; i++) {
        if (i > 31 ? (ShopState.packs_on_sale_2 >> (i - 32)) & 1 : (ShopState.packs_on_sale >> i) & 1)
            count += SaveData.packs[i].stock;
    }
    return count;
}
