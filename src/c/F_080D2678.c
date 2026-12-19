#include "global.h"
#include "structs/ShopState.h"

extern u8 UnkRam_0203B630[];
extern u16 __modsi3(s32, s32);
extern void F_080E58B8(u32, u32);
extern void UpdateHeadChecksum(void);

typedef struct
{
    u8 pad[6];
    u16 arr[0x30];
} ShopStateT;

extern ShopStateT ShopState_ asm("ShopState");

u16 F_080D2514(u16 arg0);

void F_080D2678(void) {
    s32 i = 0;
    u8 *base = UnkRam_0203B630;
    if (i < (s32) * (u16 *)(base + 0x1734)) {
        u16 *count = (u16 *)(base + 0x1734);
        u8 *p = base;
        do {
            F_080E58B8((u32)(*(u32 *)p << 10) >> 19, *(u16 *)(p + 2) >> 6);
            p += 4;
            i++;
        } while (i < (s32)*count);
    }
    UpdateHeadChecksum();
}
