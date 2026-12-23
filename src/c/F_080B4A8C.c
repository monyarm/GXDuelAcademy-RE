#include "global.h"
#include "structs/CardListScreen.h"

s32 F_080B4A8C(void) {
    s32 v0;
    u8 *p0;
    p0 = (u8 *)&CardListScreen;
    if ((u32)(p0[6168] << 26) >> 27 != 4) {
        v0 = 0;
    } else {
        PushCardListCommand(29, 0, 0, 0);
        PushCardListCommand(3, (u32)(p0[6177] << 26) >> 28, 0, 0);
        v0 = 1;
    }
    return v0;
}
