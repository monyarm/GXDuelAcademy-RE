#include "global.h"
#include "structs/PdaDuelistsScreen.h"

void CopyCanvasRows(void *, u32, u32);

void ScrollMailTextUp(void) {
    if (PdaDuelistsScreen.scroll_row) {
        u8 *dst = OBJ_TILE_ADDRESS(0x200);
        s32 row = PdaDuelistsScreen.scroll_row - 1;

        dst += row % 16 * 384;
        CopyCanvasRows(dst, row, 1);
        PdaDuelistsScreen.scroll_row--;
    }
}
