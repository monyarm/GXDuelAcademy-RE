#include "global.h"

s32 EventClearFlag(u16 *a0) {
    ClearFlag(*a0);
    UpdateHeadChecksum();
    return 1;
}
