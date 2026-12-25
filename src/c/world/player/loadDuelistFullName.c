#include "global.h"
#include "structs/SaveData.h"

extern u8 *char_full_name_ptrs[];

u8 *LoadDuelistFullName(u32 idx) {
    if (idx == 0) {
        return (u8 *)SaveData.player.name;
    }
    if (idx <= 35) {
        return char_full_name_ptrs[idx];
    }
    return NULL;
}
