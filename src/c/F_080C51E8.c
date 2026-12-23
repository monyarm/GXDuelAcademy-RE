#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C51E8(void) {
    s32 v0;
    if (PdaScreen.unk_14 != 0) {
        CallFunctionBxR0();
        v0 = 0;
    } else {
        v0 = (u16)RunPdaPage();
    }
    return v0;
}
