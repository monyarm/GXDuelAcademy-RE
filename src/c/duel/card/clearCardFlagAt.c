#include "global.h"

void ClearCardFlagAt(s32 a0, u16 a1) {
    ClearCardFlag(BIT(a0, 7) >> 7, 127 & a0, a1, a0);
}
