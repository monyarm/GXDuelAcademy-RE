#include "global.h"

extern u32 UnkRam_0202B010;

void F_080C95B4(u16 a0, u16 a1, u16 a2) {
    ObjAnimeSetAnim(&UnkRam_0202B010, a2, 0);
    ObjAnimeDraw(&UnkRam_0202B010, a0 | a1 << 16, 0, 2);
}
