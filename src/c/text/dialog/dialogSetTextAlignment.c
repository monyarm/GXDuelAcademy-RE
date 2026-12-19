#include "global.h"
#include "structs/SysState.h"

s32 *DialogSetTextAlignment(u32 a0) {
    u32 new_var;
    unsigned long v0;
    s32 *v1;
    new_var = (u32)(&SysState);
    if ((*((s32 *)(new_var + (228 << 1)))) != 0) {
        v0 = *((s32 *)(*((s32 *)(((u32)(&SysState)) + (228 << 1)))));
        if ((1 & v0) == 0) {
            if (a0 > 2) {
                a0 = 2;
            }
            *((s32 *)(*((s32 *)(((u32)(&SysState)) + (228 << 1))))) = (v0 & (-7)) | (a0 << 1);
            return (s32 *)(a0 << 1);
        } else {
            v1 = (s32 *)(1 & v0);
        }
    } else {
        v1 = (s32 *)(((u32)(&SysState)) + (228 << 1));
    }
    return v1;
}
