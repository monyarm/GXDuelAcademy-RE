#include "global.h"
#include "flags.h"
#include "structs/SaveData.h"

STATIC_ASSERT(FLAG_COUNT <= sizeof(SaveData.flags) * 8, flags_do_not_fit_the_save);

u32 GetFlag(enum Flag flag) {
    u32 idx = flag / 16;
    u16 m = MASK_BIT(flag % 16);

    if (SaveData.flags[idx] & m) return 1;
    return 0;
}
