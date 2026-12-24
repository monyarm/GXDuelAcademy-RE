#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

s32 EventUnmet(u16 *p) {
    SaveData.characters[p[0]].present = 0;
    SaveData.characters[p[0]].met = 0;
    UpdateHeadChecksum();
    return 1;
}
