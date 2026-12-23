#include "global.h"

s32 QueueActionParams3(s32, u16, u16, u16); /* extern */

void QueueLinkCardOrZone(s32 arg0, u16 arg1, u16 arg2, u16 arg3) {
    s32 var_r1;

    var_r1 = 0x4B;
    if (arg0 != 0) {
        var_r1 = 0x804B;
    }
    QueueActionParams3(var_r1, arg1, arg2, arg3);
}
