#include "global.h"

extern u16 card_total_number;

s32 F_080BE260(u16 a0) {
    s32 v0;
    u16 v1;
    switch ((u16)F_080BDD4C(a0)) {
        case 0:
            v1 = F_080BDD80(a0);
            return v1;
        case 1:
            v1 = F_080BDE88(a0);
            return v1;
        case 2:
            v1 = F_080BE090(a0);
            return v1;
        case 3:
            v1 = IsPackUnlocked(a0);
            return v1;
        case 4:
            v0 = GetCardCollectionCount(0);
            if ((u32)(__divsi3(v0 * 124 + v0 << 3, card_total_number) << 16) > 58916864) return 1;
        default:
            return 0;
    }
}
