#include "global.h"

extern u32 UnkRam_03002EF0;

void F_0809BF5C(void) {
    CallsFastClearMemory(&UnkRam_03002EF0, 240 << 1);
    F_08001D90(&UnkRam_03002EF0, 2, 0);
    F_080013B0(32);
}
