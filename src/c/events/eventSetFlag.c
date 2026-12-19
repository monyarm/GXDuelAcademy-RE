#include "global.h"

s32 EventSetFlag(u16 *a0) {
    SetFlag(*a0);
    UpdateHeadChecksum();
    return 1;
}
