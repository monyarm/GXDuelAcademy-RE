#include "global.h"
#include "structs/SaveData.h"

s32 GetTimedDuelClearCount(void) {
    s32 count = 0;
    u32 i;

    for (i = 1; i <= 200; i++)
        if (SaveData.unk_5B20[i].won) count++;
    return count;
}
