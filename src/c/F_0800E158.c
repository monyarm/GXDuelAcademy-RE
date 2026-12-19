#include "global.h"

s32 F_0800E158(s32 a0, u16 a1) {
    return (u16)TestCardFlag((128 & a0) >> 7, 127 & a0, a1, a0);
}
