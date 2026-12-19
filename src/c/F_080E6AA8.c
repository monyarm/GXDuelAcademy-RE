#include "global.h"

void F_080E6AA8(s32 a0, u16 a1) {
    if (a1 == 1) {
        SetFlag();
    } else {
        ClearFlag();
    }
    UpdateHeadChecksum();
    return;
}
