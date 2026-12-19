#include "global.h"
#include "structs/ShopState.h"

extern u8 ShopState_[] asm("ShopState");
extern u8 UnkRam_0203B630[];
extern u16 __modsi3(s32, s32);
extern void F_080E58B8(u32, u32);
extern void UpdateHeadChecksum(void);
extern u16 F_080BE32C(s32, void *);
extern s16 F_080D26B8(u16, void *);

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

u16 F_080D2514(u16 arg0);

void F_080D2678(void);

void F_080D2914(void);
