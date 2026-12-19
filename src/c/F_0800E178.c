#include "global.h"

void F_0800E178(s32 a0, u16 a1) {
    SetCardFlag((128 & a0) >> 7, 127 & a0, a1, a0);
}
