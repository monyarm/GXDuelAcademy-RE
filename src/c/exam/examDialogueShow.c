#include "global.h"
#include "structs/DuelState.h"

void ExamDialogueShow(u32 a0) {
    StrCopy((u32)&DuelState + 1083, a0);
    QueueActionParams3(257, 26, (u16)((u32)&DuelState + 1083), (u32)&DuelState + 1083 >> 16);
}
