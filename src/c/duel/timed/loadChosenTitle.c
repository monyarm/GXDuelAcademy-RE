#include "global.h"
#include "game/gfx.h"

/* copies a title's tiles to the sprites' */
void LoadChosenTitle(u16 number) {
    u8 *tiles = (u8 *)&VRAM + 0x4B40 + number * 0x800;

    LoadDataInWordChuncks((u8 *)&OBJ_VRAM + 0x2000, tiles, 0x800);
}
