#include "global.h"

extern u8 UnkRam_0203B520;

void F_080AC0F4(u16 a0) {
    if ((2 & UnkRam_0203B520) == 0) {
        AddOamEntry((a0 << 20) + (128 << 14), 129 << 7, 187 << 5);
        AddOamEntry(32 | (a0 << 20) + (128 << 14), 129 << 7, 5985);
        AddOamEntry((a0 << 20) + (128 << 14) | 64, 64, 5988);
    }
}
