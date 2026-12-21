#include "global.h"

extern u8 *location_name_ptrs[];

u8 *LoadPlaceName(u32 idx) {
    if (idx - 1 <= 24) {
        return location_name_ptrs[idx];
    }
    return NULL;
}
