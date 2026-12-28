#include "global.h"

void ClearObjTile(u16 tile) {
    FastClearMemory(tile * 32 + (u32)&OBJ_VRAM, 32);
}
