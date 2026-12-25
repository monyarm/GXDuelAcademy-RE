#include "global.h"
#include "structs/PdaDuelistsScreen.h"

void CopyCanvasRows(void *, u32, u32);

void ScrollMailTextUp(void) {
    if (PdaDuelistsScreen.unk_8) {
        u8 *dst = OBJ_TILE_ADDRESS(0x200);
        s32 row = PdaDuelistsScreen.unk_8 - 1;

        dst += row % 16 * 384;
        CopyCanvasRows(dst, row, 1);
        PdaDuelistsScreen.unk_8--;
    }
}
