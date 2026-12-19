#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

s32 EventMet(u16 *p) {
    SaveData.characters[p[0]].unk_0_0 = 1;
    SaveData.characters[p[0]].met = 1;
    UpdateHeadChecksum();
    return 1;
}

s32 EventUnmet(u16 *p);

s32 F_0809DDC0(u16 *p);
