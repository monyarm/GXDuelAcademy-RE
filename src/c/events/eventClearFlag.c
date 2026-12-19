#include "global.h"

s32 EventClearFlag(u16 *a0) {
    ClearFlag(*a0);
    F_080E6EF8();
    return 1;
}
