#include "global.h"

s32 EventSetFlag(u16 *args) {
    SetFlag(*args);
    UpdateHeadChecksum();
    return 1;
}
