#include "global.h"
#include "structs/PromptState.h"

void F_0801AB04(u32 a0, u32 a1) {
    s32 action;
    if ((1 & *(u8 *)&PromptState) == 0) {
        action = 89;
        if (a0 != 0) action = 32857;
        QueueActionParams(action, (u16)a1, 1);
    }
}
