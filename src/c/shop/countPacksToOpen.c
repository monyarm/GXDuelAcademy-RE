#include "global.h"
#include "packs.h"
#include "structs/ShopState.h"

extern u8 ShopState_[] asm("ShopState");

u16 CountPacksToOpen(void) {
    u16 count = 0;
    u8 *s = ShopState_;
    u16 *p = (u16 *)(s + 6);
    s32 n = PACK_COUNT - 1;
    do {
        if (*p != 0) count++;
        p++;
        n--;
    } while (n >= 0);
    return count;
}
