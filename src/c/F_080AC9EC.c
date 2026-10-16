#include "global.h"

extern u32 UnkRam_02004AE8;

void F_080AC9EC(u16 a0) {
    FastClearMemory(a0 * 36 + (u32)&UnkRam_02004AE8, 32);
    F_080AC4BC(a0);
}
