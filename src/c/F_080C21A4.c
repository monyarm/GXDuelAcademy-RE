#include "global.h"
#include "structs/PdaRecordScreen.h"

void F_080B64E8(void *, u32, u32);

/* scrolls the text up a row */
void F_080C21A4(void) {
    if (PdaRecordScreen.unk_8) {
        u8 *dst = (u8 *)&OBJ_VRAM + 0x4000;
        s32 row = PdaRecordScreen.unk_8 - 1;

        dst += row % 16 * 384;
        F_080B64E8(dst, row, 1);
        PdaRecordScreen.unk_8--;
    }
}
