#include "global.h"
#include "structs/MapBand.h"

void FreeMapMailSprites(void) {
    u32 i;

    FreeSprite(MapBand.icon);
    for (i = 0; i < MapBand.text_count; i++) FreeSprite(MapBand.text[i]);
    REG_WINOUT = 0x3F1F;
    MapBand.frames_left = 30;
}
