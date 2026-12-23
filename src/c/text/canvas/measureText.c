#include "global.h"

s32 F_080E00C4(s32 a0, s32 a1, u16 a2, s32 a3, s32 a4);

s32 MeasureText(s32 a0, s32 a1, u16 a2, s32 a3) {
    return F_080E00C4(a0, a1, a2, a3, 0);
}
