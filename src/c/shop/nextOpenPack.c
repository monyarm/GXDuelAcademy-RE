#include "global.h"
#include "packs.h"
#include "structs/ShopState.h"

/* the next booster pack after `pack` that is on sale, or the one before it */
u16 NextOpenPack(u16 pack, u16 back) {
    u16 result = pack;
    u16 next;
    s32 i;

    if (back) {
        for (i = 1; i < PACK_COUNT; i++) {
            next = (pack + PACK_COUNT - i) % PACK_COUNT;
            if (next > 31 ? HAS_BIT(ShopState.packs_on_sale_2, next - 32)
                          : HAS_BIT(ShopState.packs_on_sale, next)) {
                result = next;
                break;
            }
        }
    } else {
        for (i = 1; i < PACK_COUNT; i++) {
            next = (pack + i) % PACK_COUNT;
            if (next > 31 ? HAS_BIT(ShopState.packs_on_sale_2, next - 32)
                          : HAS_BIT(ShopState.packs_on_sale, next)) {
                result = next;
                break;
            }
        }
    }
    return result;
}
