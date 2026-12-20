#include "global.h"

s32 ConditionKozakysSelfDestructButton(s32 arg0) {
    if ((((*(s32 *)((u8 *)arg0 + 0)) & 0x7E000) == 0x1C000) && ((0x1E & (*(u8 *)((u8 *)arg0 + 1))) == 8)) {
        return 1;
    }
    return 0;
}
