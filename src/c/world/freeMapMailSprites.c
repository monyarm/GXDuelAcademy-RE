#include "global.h"
#include "structs/MapBand.h"

void FreeMapMailSprites(void) {
    u32 i;

    FreeSprite(MapBand.icon);
    for (i = 0; i < MapBand.text_count; i++) FreeSprite(MapBand.text[i]);
    REG_WINOUT = WINCNT_BUILD(WINCNT_ALL, WINCNT_ALL | WINCNT_BLD);
    MapBand.frames_left = 30;
}
