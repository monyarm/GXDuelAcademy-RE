#include "global.h"
#include "structs/PdaRecordScreen.h"

void CopyCanvasRows(void *, u32, u32);

void ScrollMailTextUp(void) {
    if (PdaRecordScreen.unk_8) {
        u8 *dst = (u8 *)&OBJ_VRAM + 0x4000;
        s32 row = PdaRecordScreen.unk_8 - 1;

        dst += row % 16 * 384;
        CopyCanvasRows(dst, row, 1);
        PdaRecordScreen.unk_8--;
    }
}
