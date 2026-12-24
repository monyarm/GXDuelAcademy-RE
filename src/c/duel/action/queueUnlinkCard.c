#include "global.h"

s32 QueueActionParam(s32, u16); /* extern */

void QueueUnlinkCard(s32 arg0, u16 arg1) {
    s32 var_r2;

    var_r2 = 0x4C;
    if (arg0 != 0) {
        var_r2 = 0x804C;
    }
    QueueActionParam(var_r2, arg1);
}
