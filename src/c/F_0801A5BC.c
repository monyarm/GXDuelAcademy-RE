#include "global.h"

s32 DrawDialogueText(s32, u16, u16, u16); /* extern */

void F_0801A5BC(s32 arg0, u16 arg1, u16 arg2, u16 arg3) {
    s32 var_r1;

    var_r1 = 0x4B;
    if (arg0 != 0) {
        var_r1 = 0x804B;
    }
    DrawDialogueText(var_r1, arg1, arg2, arg3);
}
