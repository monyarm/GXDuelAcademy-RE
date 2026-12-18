#include "global.h"
#include "structs/SysState.h"

s32 F_080C27A8(void) {
    s32 v1;
    u16 *p0;
    p0 = (u16 *)&SysState;
    v1 = 164;
    if ((64 & p0[v1]) != 0) F_080C21A4();
    if ((128 & p0[v1]) != 0) F_080C21EC();
    if ((3 & p0[v1]) == 0) {
        F_080C222C(1, 1);
        F_080C20DC(6);
        F_08001E28();
        v1 = 0;
    } else {
        F_080E6D88(2);
        v1 = 1;
    }
    return v1;
}
