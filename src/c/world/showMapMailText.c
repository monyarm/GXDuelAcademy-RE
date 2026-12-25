#include "global.h"
#include "structs/MapBand.h"

void ShowMapMailText(void) {
    u32 i;

    for (i = 0; i < MapBand.text_count; i++) SHOW_SPRITE(MapBand.text[i]);
    MapBand.frames_left = 30;
}
