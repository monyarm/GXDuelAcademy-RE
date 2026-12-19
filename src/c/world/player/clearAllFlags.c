#include "global.h"
#include "structs/SaveData.h"

void ClearAllFlags(void) {
    u16 *v0;
    u32 v1;
    v1 = 0;
    do {
        SaveData.flags[v1] = 0;
        v1 = v1 + 1;
    } while (v1 <= 11);
    UpdateHeadChecksum();
    return;
}
