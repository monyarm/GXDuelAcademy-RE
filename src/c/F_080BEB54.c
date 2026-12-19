#include "global.h"
#include "structs/ScreenWork.h"

struct Struct0
{
    u8 _pad0[24];
    s32 field_24;
    s32 field_28;
    u16 field_32;
};
void F_080BEB54(void) {
    s32 v0;
    s32 v1;
    v0 = F_080DC880(ScreenWork.unk_18[0].unk_8_0, ScreenWork.unk_18[0].unk_8_6, 1);
    ScreenWork.unk_18[0].unk_4 = v0;
    v1 = __umodsi3(v0, 7);
    ScreenWork.unk_18[0].unk_4 = v0 - v1;
    if ((u32)((s32 *)&ScreenWork)[6] > v0 - v1 + 34) ScreenWork.unk_18[0].unk_4 = v0 - v1 + 7;
    F_080DCA00(ScreenWork.unk_18[0].unk_4, (u32)&ScreenWork + 36);
    return;
}
