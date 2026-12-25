#include "global.h"
#include "game/gfx.h"

/* copies a title's tiles to the sprites' */
void LoadChosenTitle(u16 number) {
    u8 *tiles = BG_TILE_ADDRESS(1, 0x5A + number * 64);

    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x100), tiles, 0x800);
}
