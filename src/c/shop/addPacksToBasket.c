#include "global.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

void CallsFastClearMemory(void *dst, u32 size);

s32 AddPacksToBasket(u16 empty, u16 add_stock, u16 pack, u16 count) {
    if (empty) CallsFastClearMemory(&ShopState, 104);
    if (ShopState.basket_count + count > SHOP_BASKET_MAX) return 0;
    if (add_stock) {
        u16 stock = SaveData.packs[pack].stock + count;

        if (stock > PACK_STOCK_MAX) stock = PACK_STOCK_MAX;
        SaveData.packs[pack].stock = stock;
    }
    ShopState.basket[pack] += count;
    ShopState.basket_count += count;
    return 1;
}
