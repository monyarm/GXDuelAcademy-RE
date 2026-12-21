#include "global.h"

extern u8 UnkRam_02004CC8;
extern u8 *char_full_name_ptrs[];

u8 *LoadDuelistFullName(u32 idx) {
    if (idx == 0) {
        return &UnkRam_02004CC8;
    }
    if (idx <= 35) {
        return char_full_name_ptrs[idx];
    }
    return NULL;
}
