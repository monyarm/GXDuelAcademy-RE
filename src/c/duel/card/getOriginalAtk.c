#include "global.h"

void GetOriginalStats(s32 location, s32 *atk, s32 *def);

s32 GetOriginalAtk(u32 location) {
    s32 atk = 0;

    GetOriginalStats(location, &atk, NULL);
    return atk;
}
