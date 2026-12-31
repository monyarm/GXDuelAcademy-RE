#include "global.h"
#include "game/oam_object.h"

/* clears the entries from `from` to before `to`: not shown, behind everything */
void HideOamEntries(s32 from, s32 to) {
    s32 i;

    for (i = from; i < to; i++) {
        u32 *entry = (u32 *)&OAM_OBJECT(i);

        *entry++ = 0;
        *entry = 0;
        OAM_OBJECT(i).priority = 3;
        OAM_OBJECT(i).mode = 2;
    }
}
