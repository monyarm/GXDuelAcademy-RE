#include "global.h"
#include "structs/ScreenWork.h"

struct Off0
{
    u8 _pad0[4];
    u16 m4;
};
s32 F_080E8C30(void) {
    s32 v0;
    v0 = ((struct Off0 *)&ScreenWork)->m4;
    ((struct Off0 *)&ScreenWork)->m4 = v0 + 1;
    return v0 + 1;
}
