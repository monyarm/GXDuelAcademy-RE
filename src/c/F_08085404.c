#include "global.h"
#include "structs/CardListParams.h"

s32 F_08085404(u16 a0) {
    s32 *p0;
    p0 = (s32 *)&CardListParams;
    if ((4095 & ((u16 *)&CardListParams)[4]) == 0 && (248 << 9 & p0[2]) != 0) {
        if ((p0[2] & 128 << 9) != 0) {
            return 15;
        } else {
            return 14;
        }
    } else {
        if (BIT(a0, 7) != 0) {
            return 15;
        } else {
            return 14;
        }
    }
}
