#include "global.h"
#include "structs/SaveData.h"

void ClearAllFlags(void) {
    u16 *unused;
    u32 i;
    i = 0;
    do {
        SaveData.flags[i] = 0;
        i = i + 1;
    } while (i <= 11);
    UpdateHeadChecksum();
    return;
}
