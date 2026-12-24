#include "global.h"
#include "structs/SysState.h"

s32 RoomHandlerSlot1(void) {
    u16 *v0;
    s32 w0;
    w0 = 238 << 1;
    v0 = (u16 *)*(s32 *)((u32)&SysState + w0);
    LoadExamBackground();
    F_080A4CE4();
    F_080A562C();
    F_08001958(0);
    F_080A533C();
    DrawExamPoints(0);
    v0[10] = 0;
    v0[9] = 0;
    F_080A556C();
    DrawExamTimeBar();
    v0[4] = 30;
    return 1;
}
