#include "global.h"
#include "packs.h"
#include "structs/ShopState.h"

extern u8 ShopState_[] asm("ShopState");
extern u8 PackOpening[];
extern u16 GetPackCardNumbers(s32, void *);
extern s16 F_080D26B8(u16, void *);

void F_080D2914(void) {
    u8 buf[0x400];
    s32 i = 0;
    u8 *shop = ShopState_;
    u8 *tbl = PackOpening;
    u16 *dst = (u16 *)(tbl + 0x1740);
    u16 *src = (u16 *)(shop + 6);
    for (; i < PACK_COUNT; i++) {
        if (*src != 0) {
            *dst = F_080D26B8(GetPackCardNumbers(i, buf), buf);
        }
        dst++;
        src++;
    }
}
