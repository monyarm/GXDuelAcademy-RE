#include "global.h"
#include "packs.h"
#include "structs/ShopState.h"

/* the next pack after this one that is in the basket, PACK_COUNT for none */
u32 GetNextPackInBasket(u16 pack) {
    s32 i;

    for (i = 0; i < PACK_COUNT; i++) {
        u16 next = (i + pack + 1) % PACK_COUNT;

        if (ShopState.basket[next] != 0) return next;
    }
    return PACK_COUNT;
}
