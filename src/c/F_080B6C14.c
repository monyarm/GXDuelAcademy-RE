#include "global.h"
#include "structs/CardListScreen.h"

void F_080B64E8(void *, u32, u32);

/* scrolls the text down a row */
s32 F_080B6C14(void) {
    s32 row = CardListScreen.unk_18E8 + 12;

    if (row < CardListScreen.unk_18E6) {
        u8 *dst = (u8 *)&OBJ_VRAM + 0x2C00;

        dst += row % 14 * 512;
        F_080B64E8(dst, (u16)row, 1);
        CardListScreen.unk_18E8++;
        return 1;
    }
    return 0;
}
