#include "global.h"
#include "structs/PdaDuelistsScreen.h"

void CopyCanvasRows(void *, u32, u32);

void ScrollMailTextDown(void) {
    s32 row = PdaDuelistsScreen.scroll_row + 14;

    if (row < PdaDuelistsScreen.text_height) {
        u8 *dst = OBJ_TILE_ADDRESS(0x200);

        dst += row % 16 * 384;
        CopyCanvasRows(dst, row, 1);
        PdaDuelistsScreen.scroll_row++;
    }
}
