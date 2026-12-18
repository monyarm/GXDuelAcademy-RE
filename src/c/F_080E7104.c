#include "global.h"
#include "structs/ScreenWork.h"

s32 F_080E7104(void) {
    s32 v;
    F_080E14A4(0);
    FastClearMemory(&ScreenWork, 4);
    v = 1;
    return *(u16 *)&ScreenWork = v;
}
