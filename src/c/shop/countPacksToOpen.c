#include "global.h"
#include "packs.h"
#include "structs/ShopState.h"

u16 CountPacksToOpen(void) {
    u16 count = 0;
    s32 i;

    for (i = 0; i < PACK_COUNT; i++)
        if (ShopState.basket[i] != 0) count++;
    return count;
}
