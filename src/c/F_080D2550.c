#include "global.h"
#include "structs/ShopState.h"

extern u8 ShopState_[] asm("ShopState");
extern u8 UnkRam_0203B630[];

u16 F_080D2550(void) {
    u16 count = 0;
    u8 *s = ShopState_;
    u16 *p = (u16 *)(s + 6);
    s32 n = 0x2F;
    do {
        if (*p != 0) count++;
        p++;
        n--;
    } while (n >= 0);
    return count;
}
