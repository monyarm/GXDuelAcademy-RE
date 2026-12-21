#include "global.h"

extern u8 *D_097F0CE8[] asm("D_097F0BB4 + 0x134");

u8 *LoadPlaceName(u32 idx) {
    if (idx - 1 <= 0x18) {
        return D_097F0CE8[idx];
    }
    return NULL;
}
