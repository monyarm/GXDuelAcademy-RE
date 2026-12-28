#include "global.h"
void LoadObjTiles2D(u32 tiles, u16 tile, u16 size) {
    LoadTiles2D(OBJ_TILE_ADDRESS(tile), tiles, LOW_BYTE(size), HIGH_BYTE(size));
}
