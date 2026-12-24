#include "global.h"

void GetOriginalStats(s32 location, s32 *atk, s32 *def);

s32 GetOriginalDef(u32 location) {
    s32 def = 0;

    GetOriginalStats(location, NULL, &def);
    return def;
}
