#include "global.h"

void CopyObjTile(u16 dst, u16 src);

/* copies a rectangle of OBJ tiles (size: height << 8 | width) in the 2D mapping */
void CopyObjTileRect(u16 dst, u16 src, u16 size) {
    s32 row, col;

    for (row = 0; row < HIGH_BYTE(size); row++)
        for (col = 0; col < LOW_BYTE(size); col++) CopyObjTile(dst + (col + row * 32), src + (col + row * 32));
}
