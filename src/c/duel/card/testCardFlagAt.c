#include "global.h"

s32 TestCardFlagAt(s32 a0, u16 a1) {
    return (u16)TestCardFlag(BIT(a0, 7) >> 7, 127 & a0, a1, a0);
}
