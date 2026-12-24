#include "global.h"

extern u16 card_total_number;

s32 FindCardByPassword(u32 a0) {
    s32 v0;
    s32 v1;
    v0 = 1;
    while (v0 <= (s32)card_total_number) {
        if (GetCardPassword((u16)v0) == a0) {
            v1 = (u16)v0;
            return v1;
        } else {
            v0 = v0 + 1;
        }
    }
    v1 = 0;
    return v1;
}
