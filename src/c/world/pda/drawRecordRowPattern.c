#include "global.h"
#include "game/gfx.h"
#include "structs/PdaDuelistsScreen.h"

/* the moving pattern behind the PDA's record rows: six 32x16 pieces per row */
void DrawRecordRowPattern(u16 row) {
    u16 tile = PdaDuelistsScreen.scroll_row * 12 % 192;
    s32 y = 24;
    s32 i;

    for (i = 0; i < (row + 1) * 6; i++) {
        s32 column = i % 3;

        AddOamEntry(POSITION(column * 32 + 134, y), OBJ_32x8, (u16)(tile + 0x200));
        tile += 4;
        tile = (u32)tile % 192;
        if (column == 2) y += 8;
    }
}
