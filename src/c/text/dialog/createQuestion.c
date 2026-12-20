#include "global.h"
#include "structs/PromptState.h"

extern u32 UnkRam_020278D1;

void CreateQuestion(u32 a0) {
    if (a0 != 0) {
        StrCopy(&UnkRam_020278D1, a0);
    } else {
        PromptState.lines[0][0] = a0;
    }
    PromptState.lines[1][0] = 0;
    PromptState.lines[2][0] = 0;
    PromptState.lines[3][0] = 0;
    PromptState.unk_802 = 7;
    PromptState.unk_801 = 0;
    ((u8 *)&PromptState)[2054] = 0;
    PromptState.unk_818 = 0;
    *(u16 *)((u32)&PromptState + (2072 - 2)) = 0;
    *(u16 *)((u32)&PromptState + (2072 - 2 - 2)) = 0;
    *(u8 *)&PromptState = 1 | *(u8 *)&PromptState;
    return;
}
