#include "global.h"
#include "structs/PromptState.h"

void F_0801AB34(u32 a0, u32 a1) {
    s32 action;
    if ((1 & *(u8 *)&PromptState) == 0) {
        action = 90;
        if (a0 != 0) action = 32858;
        QueueActionParams(action, (u16)a1, 1);
    }
}
