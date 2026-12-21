#include "global.h"
#include "structs/Duelist.h"
s32 CostMakiu(u8 *param_1) {
    Duelist[((u32)(*param_1 << 31) >> 31)].unk_2AA6_6 = 1;
    return 1;
}
