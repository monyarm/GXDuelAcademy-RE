#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void CopyTextPixelsToTiles(u16 *dst) {
    s32 i;
    for (i = 0; i < TextState.width * TextState.height; i++) {
        u8 *src = &TextState.pixels[i * 64];
        s32 j;
        for (j = 0; j < 32; j++) {
            if (*src) {
                *dst &= 0xFF00;
                *dst |= *src;
            }
            src++;
            if (*src) {
                *dst = (u8)*dst;
                *dst |= *src << 8;
            }
            dst++;
            src++;
        }
    }
}
