#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

/* opens a room for good */
s32 EventSetLocationFlag(u16 *p) {
    SaveData.rooms[p[0]].open = 1;
    UpdateHeadChecksum();
    return 1;
}
