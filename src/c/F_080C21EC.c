#include "global.h"
#include "structs/PdaRecordScreen.h"

void F_080B64E8(void *, u32, u32);

/* scrolls the text down a row */
void F_080C21EC(void) {
    s32 row = PdaRecordScreen.unk_8 + 14;

    if (row < PdaRecordScreen.text_height) {
        u8 *dst = (u8 *)&OBJ_VRAM + 0x4000;

        dst += row % 16 * 384;
        F_080B64E8(dst, row, 1);
        PdaRecordScreen.unk_8++;
    }
}
