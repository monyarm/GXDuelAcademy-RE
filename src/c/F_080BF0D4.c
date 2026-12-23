#include "global.h"
#include "structs/ScreenWork.h"

void F_080B64E8(void *dst, u32 row, u32);
void F_080BEBA0(void);

/* one row down: the new last row is drawn over the one that left the map */
void F_080BF0D4(void) {
    s32 row = ROW_LIST_SCREEN->top_row + 16;
    u8 *dst = (u8 *)&VRAM + 0xB7C0;

    dst += row % 18 * 384;
    F_080B64E8(dst, row, 1);
    ROW_LIST_SCREEN->top_row++;
    F_080BEBA0();
}
