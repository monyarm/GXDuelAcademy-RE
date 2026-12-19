#include "global.h"
#include "structs/ShopState.h"

extern u8 ShopState_[] asm("ShopState");
extern u8 UnkRam_0203B630[];
extern u16 __modsi3(s32, s32);
extern void F_080E58B8(u32, u32);
extern void UpdateHeadChecksum(void);
extern u16 F_080BE32C(s32, void *);
extern s16 F_080D26B8(u16, void *);

u16 F_080D2514(u16 arg0);

void F_080D2678(void);

void F_080D2914(void) {
    u8 buf[0x400];
    s32 i = 0;
    u8 *shop = ShopState_;
    u8 *tbl = UnkRam_0203B630;
    u16 *dst = (u16 *)(tbl + 0x1740);
    u16 *src = (u16 *)(shop + 6);
    for (; i <= 0x2F; i++) {
        if (*src != 0) {
            *dst = F_080D26B8(F_080BE32C(i, buf), buf);
        }
        dst++;
        src++;
    }
}
