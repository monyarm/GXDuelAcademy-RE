#include "global.h"

extern u32 F_080E94E8;

s32 F_0800130C(void) {
    *(u16 *)(128 << 19) = 0;
    F_080E17E0((u32)&F_080E94E8 + 1);
    return 0;
}
