#include "global.h"

extern u32 UnkRam_0202048C;
extern u32 UnkRam_020204A4;

s32 F_08079B1C(u32 a0, u16 a1) {
    s32 v0;
    if (BIT(a1, 2) != 0) {
        v0 = F_0803123C(0, a0, &UnkRam_0202048C, a0);
    } else {
        if (BIT(a1, 3) != 0) {
            v0 = CanActivateInResponse(&UnkRam_020204A4, a0);
        } else {
            v0 = CanActivateOutsideChain(0, a0);
        }
    }
    if (v0 != 0) {
        return 128;
    } else {
        return 0;
    }
}
