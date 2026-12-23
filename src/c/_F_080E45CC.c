#include "global.h"
void F_080E45CC(u32 a0, u16 a1, u16 a2) {
    LoadTiles2D((u32)&OBJ_VRAM + ((u32)a1 << 5), a0, (u8)a2, a2 >> 8);
}
