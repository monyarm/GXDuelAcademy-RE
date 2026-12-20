#include "global.h"

void F_0801AA64(u32 a0, u32 a1) {
    s32 action;
    action = 84;
    if (a0 != 0) action = 32852;
    QueueActionParams(action, (u16)a1, 1);
    return;
}
