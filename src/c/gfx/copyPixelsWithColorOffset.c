#include "global.h"
#include "structs/TextState.h"

void CopyData(void *dst, const void *src, u32 size);

/* copies 8bpp pixels, which use the colors from `offset` on */
void CopyPixelsWithColorOffset(const void *src, u8 *dst, u16 offset, u16 size) {
    CopyData(dst, src, size);
    if (offset) {
        u32 i;

        for (i = 0; i < size; i++) {
            if (*dst) *dst += offset;
            else *dst = 0;
            dst++;
        }
    }
}
