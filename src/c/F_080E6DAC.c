#include "global.h"

extern u16 UnkRam_0200A1C0;

void F_080E6DAC(u32 a0) {
    if (UnkRam_0200A1C0 != a0) {
        UnkRam_0200A1C0 = a0;
        F_080F0DA0(a0);
    }
}
