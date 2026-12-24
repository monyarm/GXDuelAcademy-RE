#include "global.h"
#include "structs/CardListScreen.h"

void CopyCanvasRows(void *, u32, u32);

s32 ScrollCardTextUp(void) {
    if (CardListScreen.text_line) {
        u16 row;
        u8 *dst;

        CardListScreen.text_line--;
        row = CardListScreen.text_line;
        dst = (u8 *)&OBJ_VRAM + 0x2C00;
        dst += (u16)(row % 14u) * 512;
        CopyCanvasRows(dst, row, 1);
        return 1;
    }
    return 0;
}
