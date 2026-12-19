#include "global.h"
#include "structs/PdaScreen.h"

struct Off0
{
    u8 _pad0[18];
    u16 m18;
};
s32 F_080C6BC0(void) {
    F_080C4BDC();
    ((struct Off0 *)&PdaScreen)->m18 = 0;
    return 1;
}
