#include "global.h"
#include "packs.h"

s32 F_080BDD4C(u16 pack) {
    if (pack < 12) return 0;
    if (pack < 22) return 1;
    if (pack < 33) return 2;
    if (pack < 47) return 3;
    if (pack == PACK_DOROTHYS_GIFT) return 4;
    return 5;
}
