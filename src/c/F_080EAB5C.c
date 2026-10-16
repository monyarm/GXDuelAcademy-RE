#include "global.h"

extern u32 UnkRam_0202B038;

void F_080EAB5C(u16 a0) {
    F_080E46C0(&UnkRam_0202B038, 0, 0);
    F_080E487C(&UnkRam_0202B038, a0 * 3 + 3 << 19, 0, 2);
}
