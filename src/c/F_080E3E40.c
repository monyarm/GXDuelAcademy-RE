#include "global.h"

extern u32 OBJ_VRAM;

void F_080E3E40(u16 a0, u16 a1) {
    LoadDataInWordChuncks((a0 << 5) + (u32)&OBJ_VRAM, (a1 << 5) + (u32)&OBJ_VRAM, 32);
}
