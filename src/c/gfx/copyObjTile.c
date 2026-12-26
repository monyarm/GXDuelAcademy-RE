#include "global.h"

void CopyObjTile(u16 a0, u16 a1) {
    LoadDataInWordChuncks(a0 * 32 + (u32)&OBJ_VRAM, a1 * 32 + (u32)&OBJ_VRAM, 32);
}
