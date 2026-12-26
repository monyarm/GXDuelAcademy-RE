#include "global.h"

extern u16 UnkRam_020278A6[];

/* two locations to a halfword */
void CopyTargetSelectResult(u8 *locations, s32 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        s32 pair = i >> 1;
        u8 location;

        if (i % 2) location = HIGH_BYTE(UnkRam_020278A6[pair + 1]);
        else location = UnkRam_020278A6[pair + 1];
        locations[i] = location;
    }
}
