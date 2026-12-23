#include "global.h"
#include "structs/CardListScreen.h"

void F_080B64E8(void *, u32, u32);

/* scrolls the text up a row */
s32 F_080B6BC8(void) {
    if (CardListScreen.unk_18E8) {
        u16 row;
        u8 *dst;

        CardListScreen.unk_18E8--;
        row = CardListScreen.unk_18E8;
        dst = (u8 *)&OBJ_VRAM + 0x2C00;
        dst += (u16)(row % 14u) * 512;
        F_080B64E8(dst, row, 1);
        return 1;
    }
    return 0;
}
