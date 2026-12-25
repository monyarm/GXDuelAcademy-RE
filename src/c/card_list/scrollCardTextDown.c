#include "global.h"
#include "structs/CardListScreen.h"

void CopyCanvasRows(void *, u32, u32);

s32 ScrollCardTextDown(void) {
    s32 row = CardListScreen.text_line + 12;

    if (row < CardListScreen.text_lines) {
        u8 *dst = OBJ_TILE_ADDRESS(0x160);

        dst += row % 14 * 512;
        CopyCanvasRows(dst, (u16)row, 1);
        CardListScreen.text_line++;
        return 1;
    }
    return 0;
}
