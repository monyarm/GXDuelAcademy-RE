#include "global.h"
#include "structs/DuelFieldState.h"

struct Off0
{
    u8 _pad0[3];
    u8 m3;
};
void F_0809937C(void) {
    s32 v0;
    v0 = (u32)(((struct Off0 *)&DuelFieldState)->m3 << 29) >> 30;
    switch (v0) {
        case 0:
            F_0807E7C4();
            break;
        case 1:
            DrawFieldMarks();
            break;
        case 2:
            F_080817A4();
            break;
    }
    return;
}
