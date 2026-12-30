#include "global.h"
#include "structs/SysState.h"

/* clears the entry at `entry` if its tile is in the range: not shown, behind everything */
#define HIDE_IF_IN_RANGE(entry)            \
    tile = (entry)[2] & OBJ_ATTR2_ID_MASK; \
    if (first <= tile && tile <= last) {   \
        *(entry)++ = 0;                    \
        *(entry) = 0;                      \
        (entry)[1] = OBJ_TILE(0, 3, 0);    \
    }

/* hides the OBJs that use the tiles `first` to `last`, in the buffer and at once on the screen */
void HideOamEntriesInTileRange(u16 first, u16 last) {
    s32 i;

    for (i = 0; i < OAM_ENTRIES; i++) {
        u16 *entry = (u16 *)&OAM_BUFFER->entries[i];
        u32 tile;

        HIDE_IF_IN_RANGE(entry);
        entry = (u16 *)&OAM;
        entry += i * 4;
        HIDE_IF_IN_RANGE(entry);
    }
}
