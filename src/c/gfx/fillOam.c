#include "global.h"
#include "structs/SysState.h"

void HideOamEntries(s32 from, s32 to);

/* marks the whole OAM copy as used, so that nothing else is added until the next upload */
void FillOam(void) {
    HideOamEntries(0, OAM_ENTRIES);
    OAM_BUFFER->count = OAM_ENTRIES;
    OAM_BUFFER->affine_count = 0;
}
