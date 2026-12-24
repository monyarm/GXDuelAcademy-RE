#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
void DrawTextMaskOnTileRows(u16 *dst, u16 colors) {
    s32 tile = 0;
    s32 row;
    for (row = 0; row < TextState.height; row++) {
        u16 *p = dst;
        s32 i;
        for (i = 0; i < TextState.width; i++) {
            u8 *src = &TextState.pixels[tile * 64];
            s32 j;
            tile++;
            for (j = 0; j < 32; j++) {
                if (*src) *p = *p & 0xFF00 | colors & 0xFF;
                src++;
                if (*src) *p = *p & 0xFF | colors & 0xFF00;
                p++;
                src++;
            }
        }
        dst += 0x200;
    }
}
