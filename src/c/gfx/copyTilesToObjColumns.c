#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

/* copies a rectangle of tiles into OBJ VRAM's 32 columns */
void CopyTilesToObjColumns(u8 *dst, const u8 *src, u16 width, u16 height, u16 stride) {
    u32 size = width * 32;

    while (height) {
        LoadDataInWordChuncks(dst, src, size);
        dst += 0x400;
        src += stride * 32;
        height--;
    }
}
