#include "global.h"

s32 EventSetFlag(u16 *a0) {
    SetFlag(*a0);
    F_080E6EF8();
    return 1;
}
