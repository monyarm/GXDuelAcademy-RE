#include "global.h"

s32 F_080DC8FC(s32 *a0) {
    s32 v0;
    v0 = *a0;
    return F_080DC880((u32)(v0 << 26) >> 26, (u32)(v0 << 22) >> 28, (u32)(v0 << 16) >> 26);
}
