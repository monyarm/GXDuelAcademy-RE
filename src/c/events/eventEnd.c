#include "global.h"

s32 EventEnd(s32 a0, s32 a1) {
    if ((u16)GetFlag(61) == 1) {
        if (GetFlag(6) << 16 == 0) {
            if (Mod(65535 & Random(), 3) == 0) {
                SetFlag(6);
            } else {
                ClearFlag(6);
            }
        }
        ClearFlag(61);
    }
    return 1;
}
