#include "global.h"
#include "structs/ScreenWork.h"

struct Off0
{
    u8 _pad0[4];
    u16 m4;
};
s32 F_080E920C(void) {
    s32 v0;
    v0 = 0;
    F_080E84C0();
    F_080E845C();
    if (((struct Off0 *)&ScreenWork)->m4 > 60) v0 = 1;
    return v0;
}
