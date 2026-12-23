#include "global.h"
#include "structs/SaveData.h"

u16 F_080BE260(u16 pack);

s32 F_080BE2F4(u16 pack) {
    if (F_080BE260(pack) && SaveData.packs[pack].unk_0_1) return 1;
    return 0;
}
