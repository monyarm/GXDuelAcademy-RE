#include "global.h"

void AddOamEntry(s32, s32, u8);

void F_080E7998(s32 arg0, s32 arg1, u8 *arg2) {
    while (*arg2 != 0) {
        s32 v = (arg1 << 16) | arg0;
        u8 c = *arg2++;
        AddOamEntry(v, 0, c);
        arg0 += 8;
    }
}
