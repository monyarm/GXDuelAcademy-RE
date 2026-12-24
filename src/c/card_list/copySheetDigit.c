#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"

void F_080E1C9C(void *dst, const void *src, u32 size);

/* copies the digit or sign at an index of a sheet of 8 columns, 3 rows of 3 tiles, and clears the row below */
void CopySheetDigit(const u8 *src, u8 *dst, u16 stride, u16 index) {
    s32 row;

    src += (index >> 3) * 4096;
    src += (index & 7) * 128;
    for (row = 0; row < 3; row++) {
        F_080E1C9C(dst, src, 96);
        dst += 0x400;
        src += stride * 32;
    }
    FastClearMemory(dst, 96);
}
