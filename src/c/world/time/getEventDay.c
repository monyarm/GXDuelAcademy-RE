#include "global.h"

extern u32 SaveData;

s32 GetEventDay(u32 a0, u32 a1, u32 a2) {
    u32 v0;
    s32 *p0;
    v0 = DateToDays(a0, a1, a2);
    p0 = (s32 *)&SaveData;
    if (p0[3601] > v0) v0 = p0[3601];
    return v0;
}
