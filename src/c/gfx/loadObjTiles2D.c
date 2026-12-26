#include "global.h"
void LoadObjTiles2D(u32 a0, u16 a1, u16 a2) {
    LoadTiles2D(OBJ_TILE_ADDRESS(a1), a0, LOW_BYTE(a2), HIGH_BYTE(a2));
}
