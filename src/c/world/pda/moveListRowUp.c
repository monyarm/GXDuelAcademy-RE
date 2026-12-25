#include "global.h"
#include "structs/ScreenWork.h"

void CopyCanvasRows(void *dst, u32 row, u32);
void FillRowTextMap(void);

void MoveListRowUp(void) {
    u16 row;
    u8 *dst;

    ROW_LIST_SCREEN->top_row--;
    row = ROW_LIST_SCREEN->top_row;
    dst = BG_TILE_ADDRESS(2, 0x1BE);
    dst += (u16)(row % 18u) * 384;
    CopyCanvasRows(dst, row, 1);
    FillRowTextMap();
}
