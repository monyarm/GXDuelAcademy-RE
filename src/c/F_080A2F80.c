#include "global.h"

s32 F_080A2F80(s32 a0, s32 a1) {
    if ((u16)GetFlag(61) == 1) {
        if (GetFlag(6) << 16 == 0) {
            if (BiosMod(65535 & F_080E5740(), 3) == 0) {
                F_080E6A4C(6);
            } else {
                F_080E6A78(6);
            }
        }
        F_080E6A78(61);
    }
    return 1;
}
