#include "global.h"

extern u32 UnkRam_0202048C;
extern u32 UnkRam_020204A4;

s32 F_08079B1C(u32 a0, u16 a1) {
    s32 v0;
    if ((4 & a1) != 0) {
        v0 = F_0803123C(0, a0, &UnkRam_0202048C, a0);
    } else {
        if ((8 & a1) != 0) {
            v0 = F_08031540(&UnkRam_020204A4, a0);
        } else {
            v0 = F_08031070(0, a0);
        }
    }
    if (v0 != 0) {
        return 128;
    } else {
        return 0;
    }
}
