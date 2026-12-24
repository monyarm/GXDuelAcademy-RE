#include "global.h"
#include "structs/PdaDuelistsScreen.h"

void CopyCanvasRows(void *, u32, u32);

void ScrollMailTextDown(void) {
    s32 row = PdaDuelistsScreen.unk_8 + 14;

    if (row < PdaDuelistsScreen.text_height) {
        u8 *dst = (u8 *)&OBJ_VRAM + 0x4000;

        dst += row % 16 * 384;
        CopyCanvasRows(dst, row, 1);
        PdaDuelistsScreen.unk_8++;
    }
}
