#include "global.h"

void SetCardFlagAt(s32 a0, u16 a1) {
    SetCardFlag(BIT(a0, 7) >> 7, 127 & a0, a1, a0);
}
