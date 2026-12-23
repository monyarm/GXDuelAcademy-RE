#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

void LoadTiles2D(void *dst, const void *tiles, u16 width, u16 height) {
    u32 size = width * 32;

    while (height) {
        LoadDataInWordChuncks(dst, tiles, size);
        dst += 0x400;
        tiles += size;
        height--;
    }
}
