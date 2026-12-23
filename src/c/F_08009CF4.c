#include "global.h"
#include "structs/DuelState.h"

void F_08009CF4(u32 a0) {
    StrCopy((u32)&DuelState + 1083);
    QueueActionParams3(128 << 1, (u16)a0, (u16)((u32)&DuelState + 1083), (u32)&DuelState + 1083 >> 16);
}
