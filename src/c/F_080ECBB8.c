#include "global.h"

extern u8 UnkRam_03001860[];

void F_080ECB8C(u32 arg0);

void F_080ECBB8(u32 arg0) {
    u32 idx = arg0;
    u8 *p = UnkRam_03001860;
    u16 x, a, z;

    idx = idx > 6 ? 6 : idx;
    p = p + idx * 0x1C;
    x = *(u16 *)(p + 0x18);
    a = 0xA - x;
    z = 0;
    *(u16 *)(p + 0x1A) = a;
    *(u16 *)(p + 0x18) = z;
    *(u16 *)(p + 0x14) = *(u16 *)(*(u32 *)p);
    *(u16 *)(p + 0x16) = (-*(u16 *)(p + 0x12)) * 4;
}
