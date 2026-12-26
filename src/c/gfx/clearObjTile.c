#include "global.h"

void ClearObjTile(u16 a0) {
    FastClearMemory(a0 * 32 + (u32)&OBJ_VRAM, 32);
}
