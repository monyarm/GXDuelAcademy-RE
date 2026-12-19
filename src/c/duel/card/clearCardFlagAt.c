#include "global.h"

void ClearCardFlagAt(s32 a0, u16 a1) {
    ClearCardFlag((128 & a0) >> 7, 127 & a0, a1, a0);
}
