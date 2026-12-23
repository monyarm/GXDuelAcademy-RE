#include "global.h"

void F_08002120(u32 a0, u32 a1) {
    CopyData((a0 << 16 >> 20 << 5) + (u32)&PLTT, a1, 32);
}
