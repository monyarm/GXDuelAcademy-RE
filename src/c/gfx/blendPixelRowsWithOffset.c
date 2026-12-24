#include "global.h"
#include "structs/TextState.h"
void CopyData(void *dst, const void *src, u16 size);

/* copies 8bpp pixels two at a time, adding a palette offset to those that are not transparent */
void BlendPixelRowsWithOffset(const u8 *src, u16 *dst, u16 offset, u16 size) {
    u32 i;

    CopyData(dst, src, size);
    if (offset != 0) {
        for (i = 0; i < size / 2; i++) {
            if (*src++ != 0) *dst += offset;
            else *dst &= 0xFF00;
            if (*src++ != 0) *dst += offset << 8;
            else *dst &= 0xFF;
            dst++;
        }
    }
}
