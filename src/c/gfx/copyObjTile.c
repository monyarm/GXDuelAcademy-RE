#include "global.h"

void CopyObjTile(u16 a0, u16 a1) {
    LoadDataInWordChuncks((a0 << 5) + (u32)&OBJ_VRAM, (a1 << 5) + (u32)&OBJ_VRAM, 32);
}
