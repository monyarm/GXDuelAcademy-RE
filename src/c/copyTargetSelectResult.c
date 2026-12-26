#include "global.h"
#include "structs/TargetSelect.h"

/* two locations to a halfword */
void CopyTargetSelectResult(u8 *locations, s32 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        s32 pair = i >> 1;
        u8 location;

        if (i % 2) location = HIGH_BYTE(TargetSelect.answers[pair + 1]);
        else location = TargetSelect.answers[pair + 1];
        locations[i] = location;
    }
}
