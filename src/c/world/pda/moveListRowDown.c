#include "global.h"
#include "structs/ScreenWork.h"

void CopyCanvasRows(void *dst, u32 row, u32);
void FillRowTextMap(void);

/* one row down: the new last row is drawn over the one that left the map */
void MoveListRowDown(void) {
    s32 row = ROW_LIST_SCREEN->top_row + 16;
    u8 *dst = BG_TILE_ADDRESS(2, 0x1BE);

    dst += row % 18 * 384;
    CopyCanvasRows(dst, row, 1);
    ROW_LIST_SCREEN->top_row++;
    FillRowTextMap();
}
