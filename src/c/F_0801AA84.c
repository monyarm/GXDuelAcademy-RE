#include "global.h"

void F_0801AA84(u32 a0, u32 a1) {
    s32 action;
    action = 86;
    if (a0 != 0) action = 32854;
    QueueActionParams(action, (u16)a1, 1);
    return;
}
