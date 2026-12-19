#include "global.h"
#include "structs/ShopState.h"

#include "global.h"

s32 F_080D9874(s32, u32); /* extern */
extern u16 ShopState__u16[] asm("ShopState");

void F_080D98C8(void) {
    F_080D9874(0x53, 0xBU);
    F_080D9874(0x97, 7U);
    F_080D9874(0x108, (u32)(ShopState__u16[57] << 0x17) >> 0x1A);
    F_080D9874(0x148, 0x12U);
    F_080D9874(0x188, 8U);
}
