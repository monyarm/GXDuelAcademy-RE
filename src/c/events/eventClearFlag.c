#include "global.h"

s32 EventClearFlag(u16 *args) {
    ClearFlag(*args);
    UpdateHeadChecksum();
    return 1;
}
