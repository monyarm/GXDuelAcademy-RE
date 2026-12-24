#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
void BlitTilesToVram(u8 *tiles, u16 first, u8 height) {
    s32 i;
    for (i = 0; i < TextState.width * height; i++) {
        CopyWords64(tiles, &TextState.pixels[(first + i) * 64], 32);
        tiles += 32;
    }
}
