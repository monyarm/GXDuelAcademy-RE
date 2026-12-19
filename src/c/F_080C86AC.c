#include "global.h"
#include "structs/SaveData.h"

s32 F_080C86AC(void) {
    F_080C6EF8();
    return (u16)F_080E25BC(SaveData.unk_0_3 + 1);
}
