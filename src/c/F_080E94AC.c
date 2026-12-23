#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern u16 SysState__u16[] asm("SysState");
s32 F_080E94AC(void) {
    s32 v0;
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        v0 = 0;
    } else {
        SysState__u16[249] = 255 << 6 | SysState__u16[249];
        v0 = 1;
    }
    return v0;
}
