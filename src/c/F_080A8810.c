#include "global.h"
#include "structs/ScreenWork.h"

s32 F_080A8810(void) {
    s32 v0;
    v0 = 1 | *(u8 *)&ScreenWork;
    *(u8 *)&ScreenWork = v0;
    return v0;
}
