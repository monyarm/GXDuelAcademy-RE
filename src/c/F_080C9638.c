#include "global.h"

extern u32 UnkRam_0202B024;

void F_080C9638(u16 a0) {
    F_080E46C0(&UnkRam_0202B024, 0, 0);
    F_080E487C(&UnkRam_0202B024, a0 * 3 + 3 << 19, 0, 2);
}
