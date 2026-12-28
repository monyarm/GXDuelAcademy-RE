#include "global.h"

void CopyObjTile(u16 dst, u16 src) {
    LoadDataInWordChuncks(dst * 32 + (u32)&OBJ_VRAM, src * 32 + (u32)&OBJ_VRAM, 32);
}
