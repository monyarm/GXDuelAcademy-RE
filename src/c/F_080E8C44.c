#include "global.h"
#include "structs/ScreenWork.h"


s32 F_080E8C44(void) {
    s32 v0;
    s32 v1;
    u16 *p0;
    p0 = (u16 *)&ScreenWork;
    CallsFastClearMemory(&ScreenWork, 88);
    v0 = CheckConsistencyYUGIOHGX();
    *p0 = v0;
    v1 = 0;
    if ((u16)v0 == 1) v1 = 1;
    p0[1] = v1;
    return 1;
}
