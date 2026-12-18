#include "global.h"
#include "structs/DuelState.h"

void ExamDialogueShow(u32 a0) {
    F_080E1E08((u32)&DuelState + 1083, a0);
    DrawDialogueText(257, 26, (u16)((u32)&DuelState + 1083), (u32)&DuelState + 1083 >> 16);
}
