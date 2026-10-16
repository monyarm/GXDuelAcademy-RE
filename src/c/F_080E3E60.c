#include "global.h"

extern u32 OBJ_VRAM;

void F_080E3E60(u16 a0) {
    FastClearMemory((a0 << 5) + (u32)&OBJ_VRAM, 32);
}
