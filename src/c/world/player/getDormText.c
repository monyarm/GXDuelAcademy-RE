#include "global.h"

extern u8 *location_short_title_ptrs[];

u8 *GetDormText(u32 idx) {
    if (idx <= 2) {
        return location_short_title_ptrs[idx];
    }
    return NULL;
}
