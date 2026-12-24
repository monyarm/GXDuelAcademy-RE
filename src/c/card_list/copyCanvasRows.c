#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void CopyWords64(void *dst, const void *src, u32 size);

/* copies rows of 4-bit tiles from the canvas */
void CopyCanvasRows(u8 *dst, u16 row, u8 rows) {
    s32 i;

    for (i = 0; i < TextState.width * rows; i++) {
        CopyWords64(dst, &TextState.pixels[(i + row * TextState.width) * 64], 32);
        dst += 32;
    }
}
