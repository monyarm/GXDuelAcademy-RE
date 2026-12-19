#include "global.h"

extern u32 UnkRam_0202B038;

void F_080EAB5C(u16 a0) {
    ObjAnimeSetAnim(&UnkRam_0202B038, 0, 0);
    ObjAnimeDraw(&UnkRam_0202B038, a0 * 3 + 3 << 19, 0, 2);
}
