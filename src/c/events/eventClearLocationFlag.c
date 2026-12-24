#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

s32 EventClearLocationFlag(u16 *p) {
    SaveData.rooms[p[0]].open = 0;
    UpdateHeadChecksum();
    return 1;
}
