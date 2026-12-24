#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void DrawTextMaskOnTiles(u16 *dst, u16 colors) {
    s32 i;
    for (i = 0; i < TextState.width * TextState.height; i++) {
        u8 *src = &TextState.pixels[i * 64];
        s32 j;
        for (j = 0; j < 32; j++) {
            if (*src) *dst = *dst & 0xFF00 | colors & 0xFF;
            src++;
            if (*src) *dst = *dst & 0xFF | colors & 0xFF00;
            dst++;
            src++;
        }
    }
}
